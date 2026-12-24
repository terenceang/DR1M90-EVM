/* SPDX-License-Identifier: GPL-2.0+ */
#define CFG_SYS_SDRAM_BASE 0
#define GICD_BASE 0xdd000000
#define GICR_BASE 0xdd040000
#define CFG_EXTRA_ENV_SETTINGS \
 "ethaddr=e0:78:a3:01:02:03\0" \
 "directboot=load mmc 1:1 10000000 kernel.bin && load mmc 1:1 18000000 dtb.bin && bootm 10000000 - 18000000\0" \
 "checkboot=load mmc 1:1 10000000 kernel.bin && load mmc 1:1 18000000 dtb.bin && load mmc 1:1 20000000 check.uimg && bootm 10000000 20000000 18000000\0" \
 "netboot=test -n \"$recoveryip\" && setenv autoload no && dhcp && tftpboot 10000000 ${recoveryip}:kernel.bin && tftpboot 18000000 ${recoveryip}:dtb.bin && bootm 10000000 - 18000000\0" \
 "usbboot=usb start && load usb 0:1 10000000 kernel.bin && load usb 0:1 18000000 dtb.bin && bootm 10000000 - 18000000\0" \
 "bootargs=console=ttyS0,115200n8 console=tty1 loglevel=6 mtdparts=alspinor:7M(boot),128k(scr),128k(env) root=/dev/mmcblk1p2 rootwait rootfstype=ext4 rw init=/linuxrc\0"
#define NOTIFY_IPI 13
#define SGI_PPI_GRP (~(1 << NOTIFY_IPI))
#define COUNTER_FREQUENCY CONFIG_COUNTER_FREQUENCY
