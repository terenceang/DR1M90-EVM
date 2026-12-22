#!/bin/sh
# Mount and unmount partitions under /mnt. Called by mdev (see /etc/mdev.conf).
# Replaces the vendor's /etc/init.d/automount.sh, which mounted the root partition
# a second time and ran "rm -rf" on the mount point after unmounting.
[ -n "$MDEV" ] || exit 1

case "$ACTION" in
	add|"")
		# the root partition is listed as /dev/root, so look for it by name
		case " $(cat /proc/cmdline) " in *" root=/dev/$MDEV "*) exit 0 ;; esac
		grep -q "^/dev/$MDEV " /proc/mounts && exit 0
		mkdir -p "/mnt/$MDEV"
		mount "/dev/$MDEV" "/mnt/$MDEV" || rmdir "/mnt/$MDEV"
		;;
	remove)
		[ -d "/mnt/$MDEV" ] || exit 0
		umount -l "/mnt/$MDEV"
		rmdir "/mnt/$MDEV"	# only ever removes an empty folder
		;;
esac
