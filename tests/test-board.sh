#!/bin/sh
# Read-only checks for a fully booted HZ-DR1-EVM. Run as root after DHCP.
set -eu
export PATH=/usr/sbin:/usr/bin:/sbin:/bin
grep -q '^/dev/mmcblk1p2 / ext4 ' /proc/mounts
grep -q '^/dev/mmcblk1p1 /mnt/mmcblk1p1 vfat ro,' /proc/mounts
test "$(cat /sys/class/block/mmcblk1/device/type)" = MMC
test "$(cat /sys/devices/system/cpu/online)" = 0-1
test "$(cat /sys/class/fpga_manager/fpga0/state)" = operating
test -c /dev/fb0
test "$(hostname)" = HZ-DR1-EVM
ip -4 addr show dev eth0 | grep 'inet '
test "$(cat /sys/class/net/eth0/speed)" = 1000
test "$(devmem 0xf8800140 32)" = 0x00001461
pidof sshd >/dev/null
test -x /usr/libexec/sftp-server
ps-led
grep -q '\[heartbeat\]' /sys/class/leds/led1/trigger
grep -q '\[mmc1\]' /sys/class/leds/led2/trigger
test -c /dev/beeper
test -e /run/evm-beeped
pid=$(cat /run/evm-keys.pid)
test "$(readlink "/proc/$pid/exe")" = /sbin/evm-keys
input=$(readlink "/proc/$pid/fd/3")
test "$(cat "/sys/class/input/${input##*/}/device/name")" = hz-dr1-keys
pid=$(pidof watchdog)
test "$(readlink "/proc/$pid/fd/3")" = /dev/watchdog
tr '\000' ' ' <"/proc/$pid/cmdline" | grep -F 'watchdog -t 5 -T 60 /dev/watchdog'
echo
# WDT0 must be enabled, unpaused and reloaded during the sample window.
test $(( $(devmem 0xf8410000 32) & 1 )) -eq 1
test $(( $(devmem 0xf8800168 32) & 1 )) -eq 0
last=$(devmem 0xf8410008 32)
for i in 1 2 3 4 5 6 7; do
    sleep 1
    now=$(devmem 0xf8410008 32)
    if [ "$((now))" -gt "$((last))" ]; then
        echo "WDT0 counter reloaded. EVM startup checks passed."
        exit 0
    fi
    last=$now
done
echo "No WDT0 reload observed" >&2
exit 1
