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
Stage the new kernel, DTB and `check.uimg` under temporary names on p1.
Verify their hashes, rename all three, sync and return the volume to read-only.
Keep the previous boot files available for recovery. Write a root partition
image only from an independent RAM or rescue system with p2 unmounted.
Check its size before writing the
decompressed image. Replacing p2 discards its files, settings and SSH host keys.
For an existing board back up QSPI, the partition table and every affected
partition before staging files. Prefer updating only changed system files
from RAM with p2 mounted separately. Keep user files, SSH host keys, the
data volume, partition boundaries and microSD intact. Verify readback and
the environment at `0x520000` before rebooting.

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
* The compiled default `run checkboot` additionally loads `check.uimg` at `0x20000000` for early checks.

These commands keep the eMMC root filesystem. Use an independent rescue image
for repairing the root partition. A saved environment can lack newly added
commands. Inspect `printenv bootcmd directboot checkboot netboot usbboot` first.
If missing, `env default checkboot` imports that variable in RAM. Verify the
image and test `run checkboot` before changing a saved boot command. A saved
command loading all three files explicitly is also valid. Do not reset the
whole environment. Direct and recovery paths bypass the offline ext4 checks,
so use them only with a known healthy root.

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

## Buildroot and filesystem checks

Ethernet waits for carrier before DHCP. Check `ip -4 addr show eth0`. The
vendor MAC fallback is `e0:78:a3:01:02:03`. Assign a unique `ethaddr` per unit
before using multiple boards on the same network. SSH/SFTP permit root login
using the build password. Host keys are generated at first boot. The watchdog
has a 60-second timeout and a 5-second service interval. BusyBox ntpd keeps
the clock and RTC in UTC.

The active Motorcomm PHY is address 7 on Ethernet 0. Its phase field is
`0x51` in bits 12 through 6 of GMAC register `0xf8800140`. The complete
working register value is `0x1461`. Linux receives that value in the DTB.
U-Boot also fixes older DTBs reporting `0x621` for this PHY.

The normal boot path checks ext4 root and recognized ext4 data offline
using `e2fsck -p` before mounting root. Clean volumes can skip a full scan.
The generic checker requires MMC media at `mmcblk1`, root at p2 and an
ext4 label of `Data` for optional p3. Unknown data volumes stay untouched.
For a board-specific build, read `cat /sys/class/block/mmcblk1/device/cid`
and `blkid /dev/mmcblk1p3`. Pass `-EmmcCid` to require an exact device match
and enable the guarded GMAC reset workaround. Pass `-DataUuid` to select
the data partition by UUID instead of label. WSL equivalents are
`EVM_EMMC_CID` and `EVM_DATA_UUID`. Rebuild the checker separately with
`bash scripts/build-fsck.sh` after the processor and Buildroot builds.

A root error needing manual repair stops before mount. Data remains
unmounted even after a successful check. `S25bootfs` checks p1 with
`fsck.fat -n` before mounting it read-only. See `/run/fsck-fat.log`.
The base leaves USB and microSD unmounted.

## Power and controls

Run [tests/test-board.sh](../tests/test-board.sh) as root after DHCP.
It checks the running system and samples the WDT0 counter for a reload.
Also connect by SFTP, verify the serial log shows both ext4 checks passing,
and confirm the LED and buzzer behavior in person.

1. Watch PS_LED0 pulse and PS_LED1 flicker during an eMMC read. Listen for
   one 100 ms beep at startup. RAM recovery skips the beep and key daemon.
2. Tap each key briefly. Neither should act. Hold S6 (MIO11) for two seconds
   and release. Verify orderly reboot without a watchdog pause message.
3. Hold S5 (MIO12) for two seconds and release, or run `poweroff`.
   Linux pauses WDT0 for power-off and halt. Only power-off invokes the
   non-returning PSCI SYSTEM_OFF handler. Check UART0 for the watchdog pause,
   `Power down` and the standby prompt, with no kernel warning or stack trace.
4. Leave power connected beyond 60 seconds. The FSBL should remain silent.
   After both keys have been up for 50 ms the resident EL3 firmware accepts
   a two-second S6 hold alone and resets the processor without waiting for
   release. Verify the new FSBL banner, checked boot, DHCP and WDT0 reload.
   Removing power ends standby. Restore power to boot normally.

## Bench validation on 24 December 2026

The 1 GiB board ran the base U-Boot 2026.10 build stamped 16:05:37 +0800.
The standby implementation was checked against the 15:49:21 +0800 build.
The installed FSBL and FPGA payloads matched the pre-update backup byte
for byte. Full Linux-visible QSPI readback confirmed the boot script and
saved SPI environment survived the update. The eMMC partition table and
SSH host keys were retained. The microSD stayed unmounted.

* The candidate booted in RAM before installation. DHCP and TFTP loaded
  the kernel and DTB with matching CRCs. USB initialized without a storage
  device, so USB recovery and the UAS disk test remain unverified.
* Installed boots passed the offline root and data checks and read-only
  FAT check. Both CPUs, FPGA, gigabit Ethernet, SSH and SFTP were operational.
  The operator confirmed both LEDs and one short startup beep.
* S6 rebooted Linux normally. S5 paused WDT0 and reached standby without a
  kernel warning. After 85 seconds S6 restarted the board from QSPI. WDT0
  resumed automatically, with 5.05 seconds between sampled counter reloads.
