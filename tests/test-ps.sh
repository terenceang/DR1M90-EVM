#!/bin/bash
# Inspect the built artifacts without touching the board.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
cd "${1:-$repo/build/sw}"
sha256sum -c --quiet SHA256SUMS
cmp "$repo/build/HZ_DR1_B2B.bit" HZ_DR1_B2B.bit
cmp "$repo/hw/HZ_DR1_B2B.hpf" HZ_DR1_B2B.hpf
tools/mkimage -l kernel.bin
tools/mkimage -l boot.scr
tools/dtc -q -I dtb -O dts dtb.bin | cmp - board.dts
tools/dtc -q -I dtb -O dts u-boot.dtb >/dev/null
for opt in ARM64 LZ4 GZIP CMD_BOOTM CMD_MMC CMD_DHCP CMD_TFTPBOOT CMD_USB ENV_IS_IN_SPI_FLASH; do
    grep -qx "CONFIG_$opt=y" uboot.config || { echo "Missing U-Boot $opt"; exit 1; }
done
for opt in ARM64 BLK_DEV_INITRD RD_GZIP DEVTMPFS MMC_BLOCK MMC_SDHCI_OF_DWCMSHC EXT4_FS \
           VFAT_FS SERIAL_8250_CONSOLE FB_ANLOGIC FRAMEBUFFER_CONSOLE ANLOGIC_DMA \
           FPGA_MGR_DR1M90_FPGA DW_WATCHDOG STMMAC_ETH MOTORCOMM_8531_PHY \
           INPUT_EVDEV KEYBOARD_GPIO LEDS_GPIO LEDS_TRIGGERS LEDS_TRIGGER_HEARTBEAT GPIO_BEEPER ANLOGIC_SOC \
           USB_STORAGE USB_UAS USB_DWC2_HOST; do
    grep -qx "CONFIG_$opt=y" kernel.config || { echo "Missing built-in Linux $opt"; exit 1; }
done
grep -qx 'CONFIG_ENV_OFFSET=0x520000' uboot.config
grep -qx 'CONFIG_ENV_SIZE=0x20000' uboot.config
python3 - <<'PY'
from pathlib import Path
import re
import struct
import zlib

boot = Path("BOOT.bin").read_bytes()
uboot = Path("u-boot.bin").read_bytes()
assert len(boot) <= 0x500000 and uboot in boot, "wrong U-Boot payload or QSPI overflow"
assert b"U-Boot 2026.10 (" in uboot
assert b"Standby. Hold S6 for 2 seconds to restart." in uboot
assert b"bootcmd=run checkboot\0" in uboot
for var in (b"bootcmd", b"directboot", b"checkboot", b"usbboot", b"netboot", b"bootargs"):
    assert b"\0" + var + b"=" in uboot, var
assert b"root=/dev/mmcblk1p2 rootwait rootfstype=ext4 rw init=/linuxrc" in uboot
header = bytearray(Path("kernel.bin").read_bytes())
payload = header[64:]
del header[64:]
magic, crc, _, size, load, entry, data_crc, os, arch, kind, compression = struct.unpack_from(">7I4B", header)
header[4:8] = bytes(4)
assert magic == 0x27051956 and zlib.crc32(header) == crc
assert len(payload) == size and zlib.crc32(payload) == data_crc
assert (os, arch, kind, compression, load, entry) == (5, 22, 2, 5, 0x400000, 0x400000)
dts = Path("board.dts").read_text()
assert '"anlogic,vdmafb"' in dts and '"anlogic,axi-vdma"' in dts
phy = re.search(r'ethernet-phy@7\s*\{([^}]+)\}', dts)
assert phy and 'status = "okay"' in phy[1]
for prop in ("phase-100M", "phase-1000M"):
    assert prop + " = <0x1461>;" in phy[1]
print(f"PS checks passed. BOOT.bin has {0x500000-len(boot)} bytes of QSPI headroom.")
PY
