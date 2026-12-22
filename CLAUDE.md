# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

FPGA design plus Linux boot artifacts for the HZ-DR1-EVM board (Anlogic DR1M90GEG400, speed -2: dual Cortex-A35 + FPGA). It gives an HDMI framebuffer (resolution from EDID, 1280x720@60 by default) with the Linux boot console on `tty1`, alongside UART `ttyS0`. `README.md` holds the QSPI/eMMC flashing steps, U-Boot `bootargs` and `inittab` lines.

The only test is `hw/sim/hdmi_tb.v`, a self-checking simulation of `hw/rtl/hdmi` (command in its
header, needs iverilog). Otherwise verification is TD timing reports and behaviour on the board.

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
- Kernel options are in `anlogic_dr1m90_defconfig` (in the patch). Build drivers in (`=y`):
  modules are neither built nor installed. A boot should log no warnings; check with
  `dmesg -r | grep -E "^<[0-4]>"`.
- `sw/linux/splash.ppm` is the boot logo; `build.sh` copies it over the kernel's own. Leave
  `drivers/video/logo` out when regenerating the kernel patch.
- `sw/uboot/hz-dr1-evm.patch` does the same for U-Boot commit `617860886d`. The FSBL
  needs no patch; its board setup comes from `hw/HZ_DR1_B2B.hpf`.
- The default kernel command line is set in `sw/boot/build.sh`. Saved U-Boot settings
  override it.
- A bitstream change only reaches flash boot after `sw/boot/build.sh` repacks `BOOT.bin`.

## Architecture

Paths in this section and the next are relative to `hw/`.

`hw/rtl/system_top.v` joins two halves:

- **`design_0`**: the TD block design (`design_0/design_0.xml`): ARM processor system, VDMA, camera DVP-to-AXIS input, video timing generator (VTG), GPIO, I2C.
- **`hdmi_top`** (`rtl/hdmi/hdmi_top.v`): hand-written PL logic outside the block design, driving HDMI and the parallel LCD port.

The video path crosses both. Linux's `vdmafb` writes a framebuffer in DDR and VDMA reads it out as AXI4-Stream (`vdma_t*` ports of `design_0`), clocked by the pixel clock. The VTG block supplies the pixel clock, a 5x serial clock (`vtg_sclk`) and its registers (`vtg_timing`, `vtg_ctrl`); the vendor's own sync outputs are not used. `hdmi_top` generates the timing from those registers, aligns the VDMA stream to it, then encodes TMDS and serializes 10:1. It sends DVI signalling: no InfoFrames, no audio.

At each frame start `hdmi_top` needs the VDMA's first pixel (`tuser`) to be waiting; otherwise it drains to the next one and shows dark blue (`24'h000040`). A solid blue screen therefore means the HDMI side works and VDMA is not delivering.

The mode is set by `anlogic-vdmafb.c` in Linux: `vdmafb_modes` holds timing and PLL dividers (pixel divider `c` must be 5 times the serial divider). Changing mode stops VDMA and the generator, reprograms the PLL over its DRP registers, then restarts both. The FPGA powers up in 1280x720@60, which is also what TD's timing analysis covers, so a mode above 75 MHz needs new defaults in the VTG block.

Page flipping: all frame addresses are loaded once, then `anlogic_vdma_park()` selects one with a single register write. The VDMA's per-frame interrupt drives `FBIO_WAITFORVSYNC`. MM2S is `f2p_irq[0]` (GIC SPI 82) and S2MM is `f2p_irq[1]` (SPI 83); the vendor device tree had them swapped.

EDID and hotplug do not use `hdmi_top`. The DDC bus is the ARM's `i2c1`, and
`hdmi_hpd` is PL GPIO 11 (`portc 11`). `anlogic-vdmafb.c` handles both through the
`ddc-i2c-bus` and `hpd-gpios` device tree properties.

The PS address map (VDMA, VTG, GPIO, IIC) is in `design_0/design_0.address.xml` and must agree with the device tree.

## Editing notes

- `design_0/hdl/` and `design_0/ip/` are TD-generated, but `design_0.v` and the VTG IP also have hand edits (`vdma_*`, `vtg_sclk`, `vtg_timing`, `vtg_ctrl`) that are not in the block design. Regenerating them in TD drops those edits; check `git diff` afterwards. `system_top` instantiates `design_0` directly, so TD's `design_0_wrapper.v` is not kept.
- IP sources live in `ip_repo/`; the copies under `design_0/ip/` are generated from them.
- New PL clocks need adding to the exclusive clock groups in `constraints/timing.sdc`, which names clocks by full generated hierarchy paths. Those paths change if IP is regenerated.
- Pins are in `constraints/io.adc`.
- Never commit licence files (`*.lic`, `license_for_website/`) or vendor archives.
