# DR1M90-EVM base project

A clean starting point for the **HZ-DR1-EVM** board (Anlogic DR1M90GEG400: two
Cortex-A35 cores plus FPGA). It boots Linux with an HDMI framebuffer at a resolution
the display supports, and shows the boot messages and a login on HDMI (`tty1`) and on
the serial port (`ttyS0`).

| HDMI feature | State |
|---|---|
| 1280x720, 1024x768, 800x600, 640x480 at 60 Hz | yes, chosen from the EDID at boot |
| Change resolution while running | yes, with `fbset` |
| EDID over DDC | yes, read by Linux on `i2c-1` |
| Hotplug detect | yes, interrupt and uevent |
| Tear-free page flipping and vsync wait | yes, 3 frame buffers |
| 1920x1080@60 | no, too fast for these FPGA pins |
| Audio | no, video only (DVI signalling) |
| CEC, ARC | no, not wired to the chip on this board |

## Layout

```
hw/                 FPGA project for Tang Dynasty (TD)
  HZ_DR1_B2B.al     project file
  build.tcl         command-line build
  program.tcl       load over JTAG
  rtl/              system_top.v and the HDMI output (rtl/hdmi)
  constraints/      pins and timing
  sim/              self-checking simulation of rtl/hdmi
  design_0/         block design: ARM system, VDMA, video clocks, camera, GPIO, I2C
  ip_repo/          custom IP
sw/
  boot/             builds FSBL, U-Boot, BOOT.bin and the boot script
  fsbl/             notes on the FSBL
  uboot/            U-Boot patch
  linux/            kernel build script, kernel patch, apps
clean.sh            clean, or full clean with --all
build/              everything you flash ends up here (not in git)
```

## You need

- Windows: TD 6.2.1 SP1 (build 178840) with a licence, from Anlogic.
- Linux or WSL, with `git`, `unzip`, `lz4`, `u-boot-tools` and the usual kernel build
  packages (`build-essential bison flex bc libssl-dev`).
- The board vendor's SDK V1.1, unpacked on a Linux file system. It is not in this
  repository. The scripts only read it.

This is for the 1 GB board. The DDR settings come from `hw/HZ_DR1_B2B.hpf`.

## Build

1. FPGA, on Windows from `hw/`:

   ```
   <TD>\bin\td_commands_prompt.exe build.tcl
   ```

   Timing results are in `build/HZ_DR1_B2B_phy.ts`; negative numbers mean a violation.

2. FSBL, U-Boot and `BOOT.bin`, on Linux:

   ```
   sw/boot/build.sh <sdk dir>
   ```

3. Kernel and device tree, on Linux:

   ```
   sw/linux/build.sh <sdk dir>
   ```

| File in `build/` | Contents | Goes to |
|---|---|---|
| `BOOT.bin` | FSBL, FPGA design, U-Boot | QSPI `0x000000` |
| `boot.scr` | commands that load Linux | QSPI `0x500000` |
| `kernel.bin`, `dtb.bin` | Linux | eMMC partition 1 |

`./clean.sh` removes `build/` and the FPGA run files. `./clean.sh --all`, run on Linux,
also removes the FSBL, U-Boot and kernel work directory, for a build from nothing.

The root filesystem is the vendor's, on eMMC partition 2.

## Try the FPGA design without flashing

Start `<TD>\bin\hwserver.exe -r -s 5555`, then run
`td_commands_prompt.exe program.tcl` from `hw/`. It lasts until the next power cycle.

## Flash

Back up `/dev/mtd0` (QSPI) and eMMC partition 1 first.

1. Copy `BOOT.bin`, `boot.scr`, `kernel.bin` and `dtb.bin` to `/mnt/mmcblk1p1/` on the
   board, then run `sync`.
2. Restart with the serial console open (115200 8N1), press a key to stop at the
   U-Boot prompt, and enter:

   ```text
   sf probe 0 0 0
   load mmc 1:1 0x10000000 BOOT.bin
   sf erase 0x0 0x500000
   sf write 0x10000000 0x0 ${filesize}
   load mmc 1:1 0x10000000 boot.scr
   sf erase 0x500000 0x20000
   sf write 0x10000000 0x500000 ${filesize}
   sf erase 0x520000 0x20000
   reset
   ```

   The last erase clears saved U-Boot settings, so the ones built into this U-Boot
   are used.
3. For a login on both HDMI and serial, `/etc/inittab` needs:

   ```text
   console::respawn:/sbin/getty -L console 0 vt100
   ttyS0::respawn:/sbin/getty -L ttyS0 115200 vt100
   ```

4. Copy `sw/linux/automount.sh` over `/etc/init.d/automount.sh` (keep it executable). The
   vendor's version prints "Can't open blockdev" at boot, and could delete files on a
   drive if unmounting it failed.

5. Add `denyinterfaces can*` to `/etc/dhcpcd.conf`. Without it the network service tries to
   start the CAN ports, which logs an error for each.

6. Copy `sw/linux/login.sh` to `/etc/profile.d/`. At login it shows the board's IP address,
   the last login and the system state. On the HDMI screen it also removes the boot splash
   and gives its lines back to the console.

7. The vendor's `/etc/network/interfaces` gives `eth0` a fixed address, 192.168.1.194, on top
   of the one from DHCP. Delete its `eth0` lines to use DHCP only.

## Boot splash

Linux shows `sw/linux/splash.ppm` at the top of the HDMI screen while it boots. To use your
own picture, replace that file and rebuild the kernel. Keep it to 640x240 or smaller, on a
black background. With ImageMagick:

```
convert logo.png -background black -flatten -colors 224 -depth 8 -compress none sw/linux/splash.ppm
```

To boot without it, add `fbcon=logo-count:0` to `bootargs`.

## HDMI resolution

At boot the driver reads the display's EDID and uses the first of these that the
display lists: 1280x720, 1024x768, 800x600, 640x480. Without an EDID it uses 1280x720.

Change it while running:

```
cat /sys/class/graphics/fb0/modes
fbset -g 1024 768 1024 768 24
```

Force it at boot by adding this to `bootargs` in `sw/boot/build.sh`, or in U-Boot:

```
anlogic_vdmafb.mode=1024x768
```

1920x1080 at 30 Hz and 800x480 (for LCD panels) are also available, but are never
chosen automatically. The parallel LCD port shows the same picture and timing as HDMI.

The FPGA's LVDS pins are rated for 300 Mbps, and only 640x480 stays within that. The other
modes run at 400 to 750 Mbps, so test them with your cable and display.

To add a mode, add a line to `vdmafb_modes` in `drivers/video/fbdev/anlogic-vdmafb.c`.

## Page flipping

`/dev/fb0` holds three frames, one above the other (`yres_virtual` is 3 x `yres`). Draw in
a hidden frame, show it with `FBIOPAN_DISPLAY` (`yoffset` = frame number x `yres`), then
call `FBIO_WAITFORVSYNC`. `sw/linux/apps/fbtest/fbtest.c` is an example and a test:

```
aarch64-linux-gnu-gcc -O2 -Wall -static fbtest.c -o fbtest
./fbtest 10        # moving bar for 10 seconds, then the measured frame rate
```

## Clock

Linux sets its time from the board's RTC (PCF8563, `/dev/rtc0`) at boot. The vendor's root
filesystem has no internet time sync. To add it, on Linux:

```
sw/linux/ntp/build.sh <sdk dir>
```

Copy `build/ntpd` to `/usr/sbin/ntpd` and `sw/linux/ntp/S45ntpd` to `/etc/init.d/` on the
board, make both executable, and restart. It then corrects the clock whenever the network
is up, and saves the time to the RTC. The servers are listed in `S45ntpd`.

To set both clocks by hand, in UTC:

```
date -u -s "2026-01-31 12:00:00" && hwclock -u -w
```

The time zone is UTC. To change it, copy a zone file from a Linux PC, for example
`/usr/share/zoneinfo/Europe/Paris`, to `/etc/localtime` on the board.

## Camera

J11 takes an 8-bit parallel (DVP) camera such as an OV5640 module. The FPGA side is in
place, up to the VDMA's write channel, but there is no Linux capture driver yet.
MIPI cameras, including all Raspberry Pi ones, do not work: this chip package has no
MIPI receiver.

## HDMI information in Linux

Under `/sys/bus/platform/devices/80100000.vdmafb/`:

- `status`: `connected` or `disconnected`
- `monitor`: the display's name
- `edid`: raw EDID, up to 256 bytes

Plugging or unplugging a display sends a `change` uevent with `HOTPLUG=1`. The
kernel log names the display and its best mode. The resolution itself only changes at
boot or when you ask for it.

A solid dark blue screen means the HDMI output works but no picture data is
arriving from memory.

## Third-party files

Anlogic's IP under `hw/design_0` and `hw/ip_repo` is copyright Anlogic. The kernel and
U-Boot patches follow the licences of those projects (GPL-2.0).
