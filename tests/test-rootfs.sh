#!/bin/bash
# Check only generated regular files. Never run fsck on the board or host disks.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
work=${BR_WORK:-$HOME/dr1m90-evm-br}
br=$work/buildroot-2025.02.21
export PATH="$work/tools/usr/bin:$br/output/host/sbin:/usr/sbin:/usr/bin:/bin"
cd "${EVM_ROOTFS_OUT:-$repo/build/rootfs}"
sha256sum -c SHA256SUMS
image="$br/output/images/rootfs.ext2"
test -f "$image" && test ! -L "$image" || exit 1
test "$(stat -c %s "$image")" = 2147483648
e2fsck -fn "$image"
files=$(gzip -dc rootfs.cpio.gz | cpio -it --quiet)
for f in init linuxrc etc/profile.d/login.sh etc/init.d/{S25bootfs,S40network,S45ntpd,S50sshd} sbin/fsck.fat; do
    grep -Fxq "$f" <<<"$files" || { echo "Missing $f in RAM image"; exit 1; }
done
for f in etc/inittab etc/init.d/S40network etc/init.d/S45ntpd etc/profile.d/login.sh; do
    debugfs -R "cat /$f" "$image" 2>/dev/null | cmp - "$br/output/target/$f"
done
grep -q '^tty1::' "$br/output/target/etc/inittab"
grep -q '^ttyS0::' "$br/output/target/etc/inittab"
if [ -n "${EVM_EMMC_CID:-}" ]; then
    test "$(cat "$br/output/target/etc/evm-emmc.cid")" = "${EVM_EMMC_CID,,}"
    test -x "$br/output/target/etc/init.d/S39evmphase"
fi
echo "Buildroot image checks passed"
