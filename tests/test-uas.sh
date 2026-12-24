#!/bin/sh
# Run on the EVM with a stable, unmounted USB test disk. Read-only.
set -eu
set -o pipefail
disk=${1:-sda}
case "$disk" in sd[a-z]) ;; *) echo "Expected a USB disk name, e.g. sda" >&2; exit 2 ;; esac
dev=/dev/$disk
test -b "$dev"
path=$(readlink -f "/sys/block/$disk/device")
case "$path" in */usb*/host*/target*) ;; *) echo "Expected a USB SCSI device" >&2; exit 2 ;; esac
if grep -q "^$dev[0-9]* " /proc/mounts; then
    echo "Unmount the test disk before comparing raw reads" >&2
    exit 2
fi
host=${path%/target*}
intf=${host%/host*}
driver=$(basename "$(readlink "$intf/driver")")
protocol=$(cat "$intf/bInterfaceProtocol")
echo "$disk driver=$driver protocol=$protocol queue_depth=$(cat "$path/queue_depth")"
test "$driver" = uas && test "$protocol" = 62 || exit 1
test "$(cat "/sys/block/$disk/size")" -ge 16384
for bs in 4096 65536; do
    result=$(dd if="$dev" bs=$bs count=$((8388608/bs)) 2>/dev/null | sha256sum)
    if [ "$bs" = 4096 ]; then first=$result; else test "$result" = "$first"; fi
done
echo "Consistent 8 MiB reads: $first"
