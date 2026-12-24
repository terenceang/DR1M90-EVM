#!/bin/sh
set -eu
t=$1
here=$(dirname "$0")
# Preserve serial and HDMI logins.
grep -q '^ttyS0::' "$t/etc/inittab"
grep -q '^tty1::' "$t/etc/inittab" || echo 'tty1::respawn:/sbin/getty -L tty1 0 linux' >>"$t/etc/inittab"
sed -i 's|watchdog -t .* /dev/watchdog|watchdog -t 5 -T 60 /dev/watchdog|' "$t/etc/init.d/S15watchdog"
sed -i '/^PermitRootLogin /d' "$t/etc/ssh/sshd_config"
sed -i '1iPermitRootLogin yes' "$t/etc/ssh/sshd_config"
test -x "$t/usr/libexec/sftp-server" || find "$t/usr" -name sftp-server | grep -q .
hash=$(cat "$here/root.hash")
case "$hash" in '$6$'*) ;; *) exit 1;; esac
sed -i "s|^root:[^:]*:|root:$hash:|" "$t/etc/shadow"
chmod 600 "$t/etc/shadow"
mkdir -p "$t/mnt/mmcblk1p1" "$t/mnt/mmcblk1p3" "$t/mnt/mmcblk0p1"
test -x "$t/sbin/fsck.fat"
install -m755 "$here/ps-led" "$t/usr/bin/"
install -m755 "$here/S20psled" "$t/etc/init.d/"
# Retire the old single-button service on incremental builds.
rm -f "$t/etc/init.d/S21psshutdown" "$t/usr/sbin/ps-shutdown"
"$HOST_DIR/bin/aarch64-linux-gcc" -Os -Wall -Wextra -s "$here/evm-keys.c" -o "$t/sbin/evm-keys"
install -m755 "$here/S99evm" "$t/etc/init.d/"
install -m755 "$here/check-fat" "$t/sbin/"
install -m755 "$here/S25bootfs" "$t/etc/init.d/"
if [ -s "$here/emmc.cid" ]; then
    install -m644 "$here/emmc.cid" "$t/etc/evm-emmc.cid"
    install -m755 "$here/S39evmphase" "$t/etc/init.d/"
else
    rm -f "$t/etc/evm-emmc.cid" "$t/etc/init.d/S39evmphase"
fi
install -m755 "$here/S40network" "$t/etc/init.d/"
test -x "$t/usr/sbin/ntpd"
install -m755 "$here/S45ntpd" "$t/etc/init.d/"
install -D -m644 "$here/login.sh" "$t/etc/profile.d/login.sh"
# mdev's coldplug pass assumes modules are shipped alongside the kernel.
if ! grep -q 'test -d /lib/modules' "$t/etc/init.d/S10mdev"; then
  sed -i '/# coldplug modules/a\    test -d /lib/modules || return 0' "$t/etc/init.d/S10mdev"
fi
# Keep the boot volume read-only and avoid inode writes on reads.
sed -i 's|mount -o remount,rw /$|mount -o remount,rw,noatime /|' "$t/etc/inittab"
for f in "$t/etc/ssl/openssl.cnf" "$t/etc/ssl/ct_log_list.cnf"; do
    if [ -f "$f.dist" ] && cmp -s "$f" "$f.dist"; then
        unlink "$f.dist"
    fi
done
for f in "$t"/usr/lib/libstdc++.so.*-gdb.py; do
    if [ -f "$f" ]; then unlink "$f"; fi
done
if [ -f "$t/etc/init.d/S50crond" ] && [ ! -e "$t/etc/init.d/disabled_S50crond" ] &&
   [ -z "$(find "$t/etc/cron/crontabs" -mindepth 1 -print)" ]; then
    mv "$t/etc/init.d/S50crond" "$t/etc/init.d/disabled_S50crond"
fi
