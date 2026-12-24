# Rebuilding the EVM

Run PowerShell commands from the checkout root. Spaces in the Windows checkout path
are supported. Keep Linux sources and output trees on a case-sensitive WSL filesystem
under an absolute path without spaces. Build as a regular user.

## Inputs

* Install TD 6.2.1 SP1. The default executable is
  `C:\Anlogic\TD_6.2.1_SP1_6.2.178.840\bin\td_commands_prompt.exe`.
  Close the GUI project first. The Tcl flow recreates synthesis and implementation runs.
* Use a WSL Ubuntu installation with the board SDK V1.1 unpacked at
  `~/dr1m90_sdk/sdk`, including `fsbl`, `linux` and `u-boot` Git repositories,
  bare-metal and Linux toolchains, and `tools/bootgen/linux64/bin/albg`.
  The Windows FD installation is useful for programming. The SDK supplies the Linux
  build tools and sources.
* Host packages include `build-essential git unzip curl ca-certificates python3
  python3-dev python3-setuptools bison flex bc libssl-dev libgnutls28-dev
  libncurses-dev libelf-dev libmpc-dev libgmp-dev lz4 cpio rsync file wget
  openssl xz-utils patch perl gawk diffutils`. Use `qemu-user` and `e2fsprogs`
  for filesystem tests, `device-tree-compiler` for control tests and `iverilog` for simulation.
* The first build needs network access for missing sources. The vendor reference
  shortcut is optional. Pass `-Reference` to `scripts/link-reference.ps1` to select
  another folder. The shortcut grants no write protection.

## Build commands

```powershell
powershell.exe -ExecutionPolicy Bypass -File scripts\build-system.ps1
powershell.exe -ExecutionPolicy Bypass -File scripts\build-system.ps1 -SkipFpga
```

The second command reuses the last bitstream and timing summary. Rebuild hardware
after changing PL logic or constraints. Optional parameters are `-Td` (Windows
executable), `-Sdk` (WSL SDK directory), `-BuildrootWork` (WSL Buildroot tree),
`-EmmcCid` (32 hex digits) and `-DataUuid` (ext4 UUID, see [storage](board.md)).
The script verifies
the staged components before copying the system images. Only use files covered
by the latest successful `build/system/SHA256SUMS`.

Run individual steps during development.

```powershell
powershell.exe -ExecutionPolicy Bypass -File scripts\build-fpga.ps1
wsl.exe --exec bash scripts/build-ps.sh
wsl.exe --exec bash scripts/build-rootfs.sh
wsl.exe --exec bash tests/test-ps.sh
wsl.exe --exec bash tests/test-rootfs.sh
wsl.exe --exec bash tests/test-fsck.sh
wsl.exe --exec bash tests/test-evm-controls.sh
wsl.exe --exec bash -c 'iverilog -g2012 -o /tmp/hdmi_tb hw/sim/hdmi_tb.v hw/rtl/hdmi/*.v && vvp /tmp/hdmi_tb'
```

The processor build needs only the TD bitstream and checked-in HPF as hardware
inputs. `build/sw/` contains the resulting images, U-Boot DTB, standalone ELF and
binaries, both configs, decoded Linux device tree, logs, host tools and checksums.
`tests/test-ps.sh` compares the FPGA inputs, checks the QSPI limit and embedded
U-Boot, checks the Linux image header and data CRCs, and inspects the board drivers
and active PHY. A passing host check still requires a RAM boot on the target.

`tests/test-rootfs.sh` inspects both images for SSH, SFTP, the watchdog,
console logins and the control service. `tests/test-evm-controls.sh` checks
the compiled GPIOs and triggers and runs ARM64 key timing and simulated
beeper tests under QEMU. `tests/test-fsck.sh` uses disposable images.
Set `BR_WORK` in WSL to the same directory as `-BuildrootWork` if overridden.
Use the [board checklist](board.md#power-and-controls) for physical validation.

## Source changes

* `sw/fsbl/build.sh` clones `49f82c5fa83ab4a3c9180495b77e9ef8c20e5b3e`.
  Re-export `hw/HZ_DR1_B2B.hpf` in TD after changing DDR, pinmux or PS clocks.
* `sw/uboot/upstream/prepare.sh` imports selected drivers, device trees and
  PSCI code from Anlogic `de1741347080a54cacf9e0417a66b157b3aca694` and
  installs this repository's board code in upstream v2026.10. Edit the local
  `defconfig`, `evm.h`, `board.c` and `standby.c`, then rebuild. The upstream archive and
  standalone Bootlin toolchain have pinned SHA-256 checksums. `UBOOT_CACHE`
  defaults to `~/.cache/dr1m90-evm`. `EVM_UBOOT_SOURCE` selects a local Anlogic
  Git clone. Set `CROSS_COMPILE` to an absolute ARM64 compiler prefix to override
  the default. `KEEP_BUILD=1` retains the generated upstream source tree.
* `sw/linux/build.sh` checks out `799180e4dc84342f9ec7bd013f6c45000ade3e9c`,
  applies `hz-dr1-evm.patch` and installs `splash.ppm`. Keep required drivers
  built in. To regenerate the patch from the printed build tree, run the following
  in WSL at the checkout root. Include any other new files with `git add -N`.

```bash
git -C "$work/linux" add -N drivers/leds/hzhy_beeper.c
git -C "$work/linux" diff -- . ':(exclude)drivers/video/logo' > sw/linux/hz-dr1-evm.patch
```

* `sw/buildroot/configs/` contains the defconfig and BusyBox fragment. Add target
  services under `sw/buildroot/board/` and install them through both
  `scripts/build-rootfs.sh` and `post-build.sh`. The latter runs inside Buildroot.
  Use a fresh `BR_WORK` when changing packages or the toolchain. The default is
  `~/dr1m90-evm-br`. A salted password hash stays at
  `buildroot-2025.02.21/board/hz-dr1-evm/root.hash` under that directory.
  Enter `anlogic` for the standard EVM root account on an isolated bench.
  Remove only that file to prompt again. Keep private passwords, their hashes
  and any images containing them out of public releases.
* `bash clean.sh` removes the generated `build/` directory and TD runs.
  `--all` additionally cleans the legacy standalone Linux work directory.
  Fresh processor builds use separate `~/dr1m90-ps.*` directories and print their
  paths for debugging. They share Git objects with the SDK. Retain the SDK.
  The Buildroot tree and U-Boot cache survive cleanup.

## Factory package

Install `dosfstools` and `mtools` in WSL in addition to the normal build
dependencies. Use the SDK's `tools/genimage`. From the checkout root, after
the processor build, run these commands in PowerShell.

```powershell
wsl.exe --exec bash scripts/build-package.sh
wsl.exe --exec bash tests/test-package.sh
```

The packager verifies `build/sw/`, rebuilds the generic Buildroot rootfs
and checker under `build/package-inputs/`, then assembles the eMMC image
using [the SDK layout file](../sw/boot/mmc-image.cfg). The generic checker
uses MMC media type and the ext4 data label `Data`. Neither the checker nor
the generic rootfs is bound to one board's CID. The build uses the existing
Buildroot password. Use only the standard bench credentials for public
images and change the password before connecting to an untrusted network. Pass
`--reuse-inputs` only to repack previously built generic inputs.

Extract `build/base_evm.zip` and verify `base_evm/SHA256SUMS` inside the
extracted folder. The archive is for distribution. Program each binary
separately with a compatible tool.

| File | Destination | Contents |
|---|---|---|
| `BOOT.bin` | QSPI offset zero | Base FSBL, FPGA bitstream and U-Boot |
| `mmc_image.bin` | eMMC user area, sector zero | MBR, FAT16 boot files and 2 GiB ext4 root |

The layout assumes 17,317,888 sectors of 512 bytes. Partition 1 starts at
sector 64, p2 at 65,600 and p3 at 4,268,032. The image ends immediately
after p2 at 2,181,070,848 bytes. It includes the p3 table entry but no data
partition contents. On blank media p3 remains unformatted. Do not write
this image to a different layout or erase the entire device. Even on a
matching board, writing it replaces p1 and p2, including settings and SSH
host keys. Use [file-level updates](board.md#before-installation) to keep them.

The raw image exceeds the board's 1 GiB RAM. A single U-Boot TFTP load of
the entire image will not fit. Verify eMMC model and capacity support in
the programmer before provisioning. A successful RAM boot does not establish
that FD supports a particular eMMC chip.

## Fallback bootloaders

`wsl.exe --exec bash scripts/build-uboot.sh lean` and `full` produce separate
`build/uboot-lean/` and `build/uboot-full/` outputs using Anlogic SDK_2026.02
U-Boot 2021.01. Lean removes NAND, UBI and EFI support. For the original
SDK V1.1 build, run `EVM_UBOOT_PROFILE=legacy bash sw/boot/build.sh ~/dr1m90_sdk/sdk`
in WSL. Its files go to `build/boot-legacy/`. Vendor builds need `boot.scr`.
Upstream boots from eMMC through `check.uimg`.
