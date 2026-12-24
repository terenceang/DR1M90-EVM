"""Stage a verified DR1M90 U-Boot candidate via UART and test it without flashing."""
import base64
import getpass
import gzip
import hashlib
import os
from pathlib import Path
import re
import ipaddress
import time
import zlib

import serial

build = Path(__file__).resolve().parents[3] / "build/sw"
cid = os.environ.get("EVM_EMMC_CID", "").lower().encode()
log = bytearray()


def wait(pattern, seconds=20, interrupt=False):
    start = len(log)
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        if interrupt:
            port.write(b"\r")
        log.extend(port.read(8192))
        if re.search(pattern, log[start:]):
            return bytes(log[start:])
    raise TimeoutError(bytes(log[-500:]))


def command(line, prompt=rb"# $", seconds=10):
    port.write(line.encode() + b"\r")
    return wait(prompt, seconds)


def require(token, data):
    if token not in data:
        raise RuntimeError(data[-400:])


def test():
    images = []
    for name, addr in (("u-boot.bin", "200000"), ("handoff.bin", "1000000")):
        data = (build / name).read_bytes()
        digest = hashlib.sha256(data).hexdigest()
        require(digest + "  " + name, (build / "SHA256SUMS").read_text().splitlines())
        images.append((name, addr, data, digest))
    banner = re.search(rb"U-Boot 2026\.10 \([^)]+\)", images[0][2])
    if not banner:
        raise ValueError("Missing candidate banner")
    greeting = command("", rb"login: $|# $")
    if b"login:" in greeting:
        if b"assword:" in command("root", rb"assword: *$|# $"):
            command(os.environ.get("DR1M90_PASSWORD") or getpass.getpass("EVM root password: "))
    require(cid, command("cat /sys/class/block/mmcblk1/device/cid"))
    print(command("ip -4 a s eth0; ls -d /sys/block/mmcblk?; cat /sys/class/net/eth0/speed"), flush=True)
    require(b"STAGE_OK", command("mkdir -p /root/test-ub26 && echo STAGE'_OK'"))
    for name, addr, data, digest in images:
        path = "/root/test-ub26/ram-" + name
        if digest.encode() in command("sha256sum " + path):
            continue
        command("stty -echo; echo READY; cat > /tmp/dr1-transfer.b64; stty echo",
                rb"READY\r+\n$")
        encoded = base64.b64encode(gzip.compress(data))
        for i in range(0, len(encoded), 512):
            port.write(encoded[i:i+512] + b"\n")
            port.flush()
            time.sleep(.004)
        port.write(b"\x04")
        wait(rb"# $")
        result = command("base64 -d /tmp/dr1-transfer.b64 | gzip -dc > " + path +
                         " && sha256sum " + path + " && unlink /tmp/dr1-transfer.b64")
        require(digest.encode(), result)
        print(name, digest, flush=True)
    command("sync; if grep -q ' /mnt/mmcblk0p1 ' /proc/mounts; then "
            "umount /mnt/mmcblk0p1 || exit; fi; sync; reboot", b"U-Boot 20", 75)
    wait(rb"=> $", 15, True)
    time.sleep(.5)
    port.reset_input_buffer()
    for name, addr, data, digest in images:
        response = command(f"load mmc 1:2 {addr} /root/test-ub26/ram-{name}", rb"=> $")
        require(f"{len(data)} bytes read".encode(), response)
        response = command(f"crc32 {addr} {len(data):x}", rb"=> $")
        require(f"==> {zlib.crc32(data):08x}".encode(), response.lower())
    response = command("go 1000000", b"U-Boot 20")
    response += wait(rb"=> $", 15, True)
    require(banner[0], response)
    time.sleep(.5)
    port.reset_input_buffer()
    for line in ("setenv autoload no", "setenv netretry no", "dhcp",
                 "mdio list", "usb start", "usb storage", "sf probe"):
        try:
            print(command(line, rb"=> $", 24)[-550:], flush=True)
        except TimeoutError as exc:
            print(exc, flush=True)
            port.write(b"\x03")
            wait(rb"=> $", 5)
    if os.environ.get("DR1_TEST_TFTP"):
        server = ipaddress.IPv4Address(os.environ["DR1_TEST_TFTP"])
        command(f"setenv recoveryip {server}", rb"=> $")
        try:
            net = command("run netboot", rb"login: |Kernel panic|=> $", 100)
        except TimeoutError:
            port.write(b"\x03")
            net = wait(rb"=> $", 5)
        print(net[-400:], flush=True)
        response += net
    if b"login: " not in response:
        response += command("boot", rb"login: |Kernel panic|=> $", 90)
    for token in (banner[0], b"Starting kernel", b"login: "):
        require(token, response)
    print(banner[0].decode(), "reached Linux login")


if __name__ == "__main__":
    if not re.fullmatch(rb"[0-9a-f]{32}", cid):
        raise SystemExit("Set EVM_EMMC_CID to the expected eMMC CID before testing")
    with serial.Serial(os.environ.get("EVM_PORT", "COM55"), 115200, timeout=.12) as port:
        try:
            test()
        finally:
            (build / "ram-test.log").write_bytes(log)
