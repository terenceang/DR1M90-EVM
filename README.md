# DR1M90-EVM 720p60 HDMI Framebuffer & Linux Boot Console

Custom FPGA + Linux setup for the **HZ-DR1-EVM (Anlogic DR1M90 FPSoC)** board providing native **720p60 (`1280×720`) HDMI framebuffer output** with live Raspberry Pi–style Linux kernel boot messages and login console on HDMI (`tty1`) alongside the UART debug console (`ttyS0`).

## Repository Layout

- `fpga_work/HZ_DR1_B2B/` — Anlogic Tang Dynasty (TD 6.2.1) FPGA project (`system_top.v`, `hdmi_top.v` VDMA-to-HDMI 720p60 bridge, `hdmi_pll` 75 MHz / 375 MHz, constraints).
- `fpga_work/HZ_DR1_B2B_fb_hdmi_720p60.bit` — Built 720p60 HDMI framebuffer bitstream.
- `fpga_work/prog_fb_hdmi.tcl` — JTAG SRAM download script for TD.
- `fpga_work/linux_720p/` — Ready-to-flash Linux & boot images:
  - `BOOT.bin` — QSPI boot image (FSBL + `HZ_DR1_B2B_fb_hdmi_720p60.bit` + U-Boot, `5,201,984` bytes / `0x4f6040`).
  - `kernel.bin` — Patched Linux `6.1.111-rt42` (`uImage.lz4`) fixing early-boot `console=tty1` crash.
  - `dtb.bin` — Device Tree configured for `1280×720@60Hz` `vdmafb`, microSD (`sdhci0`) enabled, unused Goodix touchscreen & `eth1` disabled.
- `patches/linux-720p-hdmi-console.patch` — Kernel (`kernel/printk/printk.c`) and Device Tree (`anlogic-dr1m90-softip.dts`, `anlogic-dr1m90-ad101-v20.dts`) patch against the DR1M90 SDK V1.1 Linux tree.

## Key Fixes Included

1. **720p60 HDMI VDMA Bridge (`hdmi_top.v`)**:
   - `1280×720` (`HTOTAL=1650`, `VTOTAL=750`, `VIC=4`) at `75 MHz` pixel clock (`375 MHz` 5× TMDS serial clock).
   - Frame-synchronized AXI4-Stream VDMA-to-HDMI bridge with dark-blue fallback when VDMA is idle.
2. **Linux `console=tty1` Fix (`kernel/printk/printk.c`)**:
   - Restored upstream `early_initcall(printk_activate_kthreads)` instead of Anlogic's `CONFIG_ANLOGIC_SOC` hook that invoked `kthread_run()` inside `register_console()` before `kthreadd` existed.
3. **Device Tree Cleanup**:
   - Set `vdmafb` `native-mode = <&timing_1280x720>` (`160×45` framebuffer console).
   - Disabled unpopulated Goodix touchscreen (`touchscreen@14`) and `eth1` (`eqos1`/`eth_phy3`), while keeping `sdhci0` (microSD) enabled.

## Flashing to QSPI & eMMC

1. Copy `fpga_work/linux_720p/{BOOT.bin,kernel.bin,dtb.bin}` to eMMC partition 1 (`/mnt/mmcblk1p1/`).
2. Stop at the U-Boot prompt and flash `BOOT.bin` to QSPI (`0x0`..`0x500000`, keeping `boot.scr` at `0x500000` intact):
   ```text
   load mmc 1:1 0x10000000 BOOT.bin
   sf probe 0 0 0
   sf erase 0x0 0x500000
   sf write 0x10000000 0x0 0x4f6040
   setenv bootargs 'console=ttyS0,115200n8 console=tty1 earlycon=uart,mmio32,0xf8400000 loglevel=8 mtdparts=alspinor:7M(boot),128k(scr),128k(env) root=/dev/mmcblk1p2 rootwait rootfstype=ext4 rw init=/linuxrc'
   saveenv
   reset
   ```
3. Ensure `/etc/inittab` has login prompts for both HDMI (`console`) and serial (`ttyS0`):
   ```text
   console::respawn:/sbin/getty -L console 0 vt100
   ttyS0::respawn:/sbin/getty -L ttyS0 115200 vt100
   ```
