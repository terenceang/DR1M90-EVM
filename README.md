# DR1M90-EVM base project

A clean starting point for the **HZ-DR1-EVM** board (Anlogic DR1M90GEG400: two
Cortex-A35 cores plus FPGA). It boots Linux with a 1280x720@60 HDMI framebuffer
and shows the boot messages and a login on HDMI (`tty1`) and on the serial port
(`ttyS0`).

| HDMI feature | State |
|---|---|
| 1280x720@60 output | yes |
| EDID over DDC | yes, read by Linux on `i2c-1` |
| Hotplug detect | yes, interrupt and uevent |
| Other resolutions | no, the mode is fixed when the FPGA is built |
| Audio | no, the HDMI core supports it but nothing feeds it |
| CEC, ARC | no, not wired to the chip on this board |

## Layout

```
hw/                 FPGA project for Tang Dynasty (TD)
  HZ_DR1_B2B.al     project file
  build.tcl         command-line build
  program.tcl       load over JTAG
  rtl/              system_top.v and the HDMI output (rtl/hdmi)
  constraints/      pins and timing
  design_0/         block design: ARM system, VDMA, camera, LCD, GPIO, I2C
  al_ip/, ip_repo/  PLL and custom IP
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

   The design has small setup and hold violations that are known and still open. See
   `build/HZ_DR1_B2B_phy.ts`.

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

## HDMI information in Linux

Under `/sys/bus/platform/devices/80100000.vdmafb/`:

- `status`: `connected` or `disconnected`
- `monitor`: the display's name
- `edid`: raw EDID, up to 256 bytes

Plugging or unplugging a display sends a `change` uevent with `HOTPLUG=1`. The
kernel log says whether the display is HDMI or DVI and lists 1280x720@60.

A solid dark blue screen means the HDMI output works but no picture data is
arriving from memory.

## Web console

`sw/linux/apps/webconsole/webconsole.c` offers `/bin/login` over HTTP on port
7681. It has no encryption, so use it only on a network you trust. Build it with
`aarch64-linux-gnu-gcc -O2 -Wall webconsole.c -lutil -o webconsole`.

## Third-party files

Anlogic's generated IP under `hw/design_0` and `hw/al_ip`, and the encrypted HDMI
core in `hw/rtl/hdmi/core`, are copyright Anlogic. The kernel and U-Boot patches
follow the licences of those projects (GPL-2.0).
