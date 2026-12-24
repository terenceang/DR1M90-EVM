# Original SDK recovery procedure

Only use these steps with the original vendor bootloader and root filesystem.
The final erase resets saved settings and would remove an existing checked boot configuration.
For current upstream builds use [the board guide](board.md).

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

4. Copy `sw/rootfs/vendor/automount.sh` over `/etc/init.d/automount.sh` (keep it executable). The
   vendor's version prints "Can't open blockdev" at boot, and could delete files on a
   drive if unmounting it failed.

5. Add `denyinterfaces can*` to `/etc/dhcpcd.conf`. Without it the network service tries to
   start the CAN ports, which logs an error for each.

6. Copy `sw/rootfs/login.sh` to `/etc/profile.d/`. At login it shows the board's IP address,
   the last login and the system state. On the HDMI screen it also removes the boot splash
   and gives its lines back to the console.

7. The vendor's `/etc/network/interfaces` gives `eth0` a fixed address, 192.168.1.194, on top
   of the one from DHCP. Delete its `eth0` lines to use DHCP only.


## Clock

Linux sets its time from the board's RTC (PCF8563, `/dev/rtc0`) at boot. The vendor's root
filesystem has no internet time sync. To add it, on Linux:

```
bash sw/rootfs/vendor/ntp/build.sh <sdk dir>
```

Copy `build/ntpd` to `/usr/sbin/ntpd` and `sw/rootfs/S45ntpd` to `/etc/init.d/` on the
board, make both executable, and restart. It then corrects the clock whenever the network
is up, and saves the time to the RTC. The servers are listed in `S45ntpd`.

To set both clocks by hand, in UTC:

```
date -u -s "2026-01-31 12:00:00" && hwclock -u -w
```

The time zone is UTC. To change it, copy a zone file from a Linux PC, for example
`/usr/share/zoneinfo/Europe/Paris`, to `/etc/localtime` on the board.
