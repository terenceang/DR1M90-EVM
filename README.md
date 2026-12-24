# HZ-DR1-EVM reference platform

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

## Build the complete system

This base targets the **1 GiB HZ-DR1-EVM**. Run from PowerShell at the repository root.

```powershell
powershell.exe -ExecutionPolicy Bypass -File scripts\build-system.ps1
```

For the standard EVM login, enter `anlogic` at the first Buildroot root password prompt.
Use a unique password outside a trusted bench network. The command rebuilds the FPGA,
checks timing, compiles the processor software, and verifies the files in
`build/system/`. It leaves the board untouched.

| Component | Source |
|---|---|
| FPGA | `hw/HZ_DR1_B2B.al` and `hw/HZ_DR1_B2B.hpf`, TD 6.2.1 SP1 |
| FSBL | Anlogic SDK V1.1, `49f82c5`, UART0 |
| U-Boot | Upstream 2026.10, local DR1M90 port and Anlogic SDK_2026.02 drivers |
| Linux | Anlogic 6.1.111-rt42 at `799180e4dc84` plus the EVM patch, standard preemption |
| Root filesystem | Buildroot 2025.02.21, Cortex-A35, Bootlin AArch64 glibc |

Install licensed Tang Dynasty on Windows and the vendor SDK on the WSL Ubuntu
filesystem at `~/dr1m90_sdk/sdk`. See [build requirements and individual commands](docs/build.md)
for other locations, dependencies and how to change the sources. FD 2025.7 includes
the JTAG tools for deployment. The build uses the SDK's Linux bootgen.

| File in `build/system/` | Destination |
|---|---|
| `BOOT.bin` | QSPI offset 0, includes FSBL, FPGA and upstream U-Boot |
| `kernel.bin` and `dtb.bin` | FAT partition 1 of eMMC |
| `rootfs.ext2.gz` | Compressed 2 GiB ext4 partition image for eMMC partition 2 |
| `rootfs.cpio.gz` and `rootfs.uimg` | RAM root filesystem for testing |
| `check.uimg` | Required on eMMC partition 1 for checked boot |
| `SHA256SUMS` | Checksums of the deployment files |

See [boot, recovery and storage](docs/board.md) before installing images. Preserve the
partition table, data partition and removable media. The vendor root filesystem has
[separate setup instructions](docs/vendor-rootfs.md).

### Standard factory images

Download `base_evm.zip` from [GitHub Releases](https://github.com/terenceang/DR1M90-EVM/releases/latest)
for both images, or get `BOOT.bin` and `mmc_image.bin.gz` individually.
Decompress the eMMC image before programming. Verify the raw files against
`SHA256SUMS`. Change the default root password before network deployment.

After the system build, run `wsl.exe --exec bash scripts/build-package.sh`.
This creates `build/base_evm.zip` and the unpacked `build/base_evm/` folder
with `BOOT.bin`, `mmc_image.bin` and `SHA256SUMS`. The raw eMMC image replaces
the partition table, boot volume and root filesystem. Check the
[required layout and packaging instructions](docs/build.md#factory-package)
before using it. Building the package never contacts the board.

## Start a new project

**External projects must treat this base repository as read-only.** Create a
separate repository for each project and use its own Git remote. Keep edits and
build outputs in that project, including when using links or scripts. Make
shared updates directly in the DR1M90-EVM repository.

| Path | What belongs here |
|---|---|
| `hw/` | Tang Dynasty project, block design, constraints, IP, RTL, simulation and JTAG script |
| `sw/boot/` and `sw/fsbl/` | Boot image packaging and first-stage loader |
| `sw/uboot/` | Upstream board support and vendor fallback profiles |
| `sw/linux/` | Kernel build, device tree and driver patch, boot splash |
| `sw/buildroot/` | Board init scripts, configuration and early filesystem checks |
| `sw/rootfs/` | Login and time services shared with the vendor root filesystem |
| `sw/apps/` | ARM applications including the framebuffer example |
| `scripts/` and `tests/` | Host build commands and verification |
| `build/` | Generated files, ignored by Git |

Keep application code under `sw/apps/` and add project-specific hardware to `hw/rtl/`.
Update the TD project file when adding RTL. Export the HPF again if the processor
configuration changes. Keep PL addresses, interrupts, Linux device tree and drivers
in sync. Use a separate `-BuildrootWork` path for each derived project to isolate its
packages and root password.

For the local [vendor reference](vendor/HZ-DR1_EVM_Reference.lnk), run
`powershell.exe -ExecutionPolicy Bypass -File scripts\link-reference.ps1` once per
checkout. This creates an Explorer shortcut to the sibling `HZ-DR1_EVM_Reference`
folder. The reference is read-only by convention and stays outside Git.

## Try the FPGA design without flashing

Use `hw/program.tcl` with TD's hwserver in JTAG boot mode with Linux stopped.
Reloading active hardware beneath Linux drivers can hang the board.

## PS LEDs

Buildroot starts the Linux heartbeat on **PS_LED0** (MIO7, `led1`) and shows
eMMC activity on **PS_LED1** (MIO8, `led2`). Run `ps-led` on the board to see
the active triggers and current brightness. To control either LED as root, use
its board number (`0` or `1`) and choose `on`, `off`, `heartbeat` or `emmc`.

```sh
ps-led 0 on
ps-led 1 off
ps-led defaults
```

Manual settings last until changed or rebooted. Edit the `defaults` case in
[`ps-led`](sw/buildroot/board/ps-led) to change the startup behavior for a project.

## Power controls and startup

After normal startup the onboard buzzer sounds once for 100 ms. The
[button service](sw/apps/evm-keys.c) listens only to the onboard GPIO keys.
It ignores short presses, repeats, simultaneous presses and keys already down
at startup. Stop it with `/etc/init.d/S99evm stop` to reuse the keys.

| State | Control | Action |
|---|---|---|
| Linux | S5 / PS_KEY0 / MIO12 | Hold two seconds and release for graceful shutdown |
| Linux | S6 / PS_KEY1 / MIO11 | Hold two seconds and release for graceful reboot |
| Powered standby | S6 alone | Hold for two seconds to restart from QSPI |

Wait for `Standby. Hold S6 for 2 seconds to restart.` on UART0 before
disconnecting power or pressing S6. The LEDs go dark earlier. The shutdown
path pauses the hardware watchdog. Each normal boot starts servicing it again
every five seconds with a 60-second timeout. See [board verification](docs/board.md#power-and-controls).

## USB storage

The Linux base supports UAS on the high-speed DWC2 port and standard USB
mass storage. See [USB verification](docs/board.md#usb-storage) for a read-only test.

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

Force it at boot by adding this to `bootargs` in `sw/uboot/upstream/evm.h`, or in U-Boot:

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
call `FBIO_WAITFORVSYNC`. `sw/apps/fbtest/fbtest.c` is an example and a test:

```
aarch64-linux-gnu-gcc -O2 -Wall -static fbtest.c -o fbtest
./fbtest 10        # moving bar for 10 seconds, then the measured frame rate
```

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
