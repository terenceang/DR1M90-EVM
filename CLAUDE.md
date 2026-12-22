# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

FPGA design plus Linux boot artifacts for the HZ-DR1-EVM board (Anlogic DR1M90GEG400, speed -2: dual Cortex-A35 + FPGA). It gives a 1280x720@60 HDMI framebuffer with the Linux boot console on `tty1`, alongside UART `ttyS0`. `README.md` holds the QSPI/eMMC flashing steps, U-Boot `bootargs` and `inittab` lines.

There are no testbenches, linter or tests. Verification is TD timing reports and behaviour on the board.

## Layout, build and flash

See `README.md`. `hw/` is the TD project, `sw/` is everything on the ARM cores.
Build scripts: `hw/build.tcl`, `sw/boot/build.sh`, `sw/linux/build.sh`. They
all write to `build/`.

- TD returns exit code 0 on failure and waits for input unless a script ends with
  `exit`. `build.tcl` prints `BUILD OK` or `BUILD FAILED`; timing is in
  `build/HZ_DR1_B2B_phy.ts`.
- `build.tcl` repeats the run settings (device, constraints, IP constraints). If TD's GUI
  changes them, update it. New RTL files only need adding to `HZ_DR1_B2B.al`.
- `./clean.sh` cleans; `./clean.sh --all` on Linux also removes the software work dir.
- `sw/linux/hz-dr1-evm.patch` applies to SDK V1.1 kernel commit
  `799180e4dc84` and contains every kernel change. Edit the kernel in the work dir
  of `build.sh`, then regenerate the patch; `build.sh` resets that tree.
- `sw/uboot/hz-dr1-evm.patch` does the same for U-Boot commit `617860886d`. The FSBL
  needs no patch; its board setup comes from `hw/HZ_DR1_B2B.hpf`.
- The default kernel command line is set in `sw/boot/build.sh`. Saved U-Boot settings
  override it.
- A bitstream change only reaches flash boot after `sw/boot/build.sh` repacks `BOOT.bin`.

## Architecture

Paths in this section and the next are relative to `hw/`.

`hw/rtl/system_top.v` joins two halves:

- **`design_0`**: the TD block design (`design_0/design_0.xml`): ARM processor system, VDMA, camera DVP-to-AXIS input, parallel LCD output through the video timing generator, GPIO, I2C.
- **`hdmi_top`** (`rtl/hdmi/hdmi_top.v`): hand-written PL logic outside the block design.

The HDMI path crosses both. Linux's `vdmafb` writes a framebuffer in DDR, VDMA reads it out as AXI4-Stream (`vdma_t*` ports of `design_0`), clocked by `hdmi_pixel_clk`, which `hdmi_top` sends back into the block design. `hdmi_top` then feeds the encrypted HDMI 1.4b core and the 10:1 LVDS serializer. `hdmi_pll` makes 75 MHz pixel and 375 MHz serial clocks from the 25 MHz `pl_clk`.

`video_source_test` is not just a test pattern: its `user`/`ready` signals are the timing master for the bridge. The bridge drains VDMA until SOF (`tuser`), aligns it to the generator's frame start, and shows dark blue (`24'h000040`) when not synced. A solid blue screen therefore means the HDMI side works and VDMA is not delivering.

EDID and hotplug do not use the HDMI core. The DDC bus is the ARM's `i2c1`, and
`hdmi_hpd` is PL GPIO 11 (`portc 11`). `anlogic-vdmafb.c` handles both through the
`ddc-i2c-bus` and `hpd-gpios` device tree properties.

The video mode is duplicated and must change together: the timing parameters appear twice in `hdmi_top.v` (generator and HDMI core, plus `VIDEO_VIC`), along with `hdmi_pll`, the device tree's `vdmafb` timing and the kernel patch.

The PS address map (VDMA, VTG, GPIO, IIC) is in `design_0/design_0.address.xml` and must agree with the device tree.

## Editing notes

- `design_0/hdl/`, `design_0/ip/` and `al_ip/` are TD-generated. Change them through TD's block design or IP editor. `design_0_wrapper.v` is stale (no `vdma_*` ports); `system_top` instantiates `design_0` directly.
- IP sources live in `ip_repo/`; the copies under `design_0/ip/` are generated from them.
- New PL clocks need adding to the exclusive clock groups in `constraints/timing.sdc`, which names clocks by full generated hierarchy paths. Those paths change if IP is regenerated.
- Pins are in `constraints/io.adc`.
- Never commit licence files (`*.lic`, `license_for_website/`) or vendor archives.
