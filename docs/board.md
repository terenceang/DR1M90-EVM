# Boot and recovery

The 1 GiB board uses UART0 at 115200 8N1 and an HDMI console. Interrupt U-Boot
on the serial port and inspect `printenv bootcmd bootargs ethaddr`. Saved SPI
settings override compiled defaults. Verify the target before replacing firmware.

| Location | Use |
|---|---|
| QSPI `0x000000` through `0x4fffff` | `BOOT.bin` with FSBL, FPGA and U-Boot |
| QSPI `0x500000` | Legacy boot script |
| QSPI `0x520000` | 128 KiB U-Boot environment within Linux mtd0 |
| eMMC `1:1` | FAT boot files, read-only at `/mnt/mmcblk1p1` under Buildroot |
| eMMC `1:2` | ext4 system root, `/dev/mmcblk1p2`, `init=/linuxrc` |
| eMMC `1:3` | Optional data partition |
| MMC 0 | Removable microSD |

## Before installation

Use the same build for the FPGA, kernel and DTB. Check `SHA256SUMS` and boot
candidates from RAM first. `sw/uboot/upstream/ram-test.py` uses Python and pyserial
on Windows. It verifies the supplied `EVM_EMMC_CID`, stages files on eMMC p2,
reboots through `EVM_PORT` (default COM55) and tests `build/sw/u-boot.bin`.
It boots the installed kernel unless a test TFTP server is selected with
`DR1_TEST_TFTP`. `handoff.bin` is for the RAM test only.

For a persistent bootloader update, stop Linux and use JTAG mode with the FD
programmer to write and verify only `BOOT.bin` at zero. Preserve the script
and environment. The Linux MTD partition labelled env has a different offset.
Stage the new kernel and DTB under temporary names on p1, verify their hashes,
rename them, sync and return the volume to read-only. Keep the previous boot
files available for recovery. Update the root partition only from an independent
RAM or rescue system with p2 unmounted. Check its size before writing the
decompressed image. Replacing p2 discards its files, settings and SSH host keys.

## Test the root filesystem in RAM

Place the matched kernel, DTB and `rootfs.uimg` on a FAT USB disk for testing.
Interrupt U-Boot and enter the following commands one at a time. Check each
load succeeds before continuing. This session uses a RAM root. Leave the
environment unsaved so that the next restart resumes the eMMC boot path.

```text
usb start
load usb 0:1 10000000 kernel.bin
load usb 0:1 18000000 dtb.bin
load usb 0:1 20000000 rootfs.uimg
setenv bootargs console=ttyS0,115200n8 console=tty1 loglevel=6 root=/dev/ram0 rw rdinit=/init
bootm 10000000 20000000 18000000
```

## Recovery commands

* `run directboot` loads `kernel.bin` and `dtb.bin` from eMMC 1:1.
* `run usbboot` reads the same filenames from USB 0:1.
* Set `recoveryip` to a trusted TFTP server IPv4 address and `run netboot`.
  U-Boot obtains its own address by DHCP.
* `run checkboot` additionally loads `check.uimg` at `0x20000000` for early checks.

These commands keep the eMMC root filesystem. Use an independent rescue image
for repairing the root partition. A saved environment can lack newly added
commands. Inspect `printenv` before making changes.

## USB storage

This board's DWC2 host supports USB 2.0 high speed and has no hardware
scatter-gather support. On this ARM64 Anlogic host, the kernel patch limits
the UAS SCSI queue to one segment per request and two active commands. It
passes the linear buffer through the normal USB DMA mapping path. Other
controllers keep their existing capability checks and device quirks still apply.

On the board, with a stable, unmounted USB test disk, run
`sh test-uas.sh sda` using [the test script](../tests/test-uas.sh).
It checks the USB driver and protocol and compares reads of the first 8 MiB.
Use `dmesg` to check for I/O failures or resets. The expected result on a
compatible drive is `driver=uas protocol=62 queue_depth=2`. A Bulk-Only
Transport drive continues to use `usb-storage`. U-Boot USB recovery uses
its own storage driver.

## Buildroot and optional filesystem checks

Ethernet waits for carrier before DHCP. Check `ip -4 addr show eth0`. The
vendor MAC fallback is `e0:78:a3:01:02:03`. Assign a unique `ethaddr` per unit
before using multiple boards on the same network. SSH/SFTP permit root login
using the build password. Host keys are generated at first boot. The watchdog
has a 60-second timeout and a 5-second service interval. BusyBox ntpd keeps
the clock and RTC in UTC.

Read the board identity with `cat /sys/class/block/mmcblk1/device/cid`. Pass
that value to `-EmmcCid` for a board-specific checker and the guarded GMAC
reset workaround. The default generic build leaves the workaround disabled.
For a standalone checker, set `EVM_EMMC_CID` in WSL and run
`bash scripts/build-fsck.sh` after building the PS and root filesystem.
Set `EVM_DATA_UUID` only for a known ext4 data partition that should also
be checked. The checker refuses a different eMMC CID or unexpected root.

The early image runs `e2fsck -p` before mounting root and stops if manual
repair is required. Install it as `check.uimg` on p1 before selecting
`run checkboot`. Without a saved environment the default is direct boot.
`S25bootfs` checks the boot FAT with `fsck.fat -n` before mounting it read-only.
See `/run/fsck-fat.log`. The base leaves USB, data and microSD unmounted.
The QEMU test uses disposable file images and a separate dummy-CID checker.
