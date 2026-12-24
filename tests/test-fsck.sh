#!/bin/bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
work=${BR_WORK:-$HOME/dr1m90-evm-br}
# Never replace the deployable checker with a test image.
export EVM_EMMC_CID=00000000000000000000000000000000
export EVM_FSCK_OUT="$work/fsck-test"
out="$work/fsck-out"
export PATH="$work/tools/usr/bin:$work/buildroot-2025.02.21/output/host/sbin:/usr/sbin:/usr/bin:/bin"
for f in "$repo/sw/buildroot/initramfs/init" "$repo/sw/buildroot/board/"*; do sh -n "$f"; done
bash "$repo/scripts/build-fsck.sh" > "$work/fsck-build.log" 2>&1 || { tail -12 "$work/fsck-build.log"; exit 1; }
tail -9 "$work/fsck-build.log"
tree=$(sed -n 's/^Test tree //p' "$work/fsck-build.log" | tail -1)
test -x "$tree/sbin/e2fsck"
qemu-aarch64 -L "$tree" "$tree/lib/ld-linux-aarch64.so.1" --list-diagnostics | grep 'path.system_dirs' || :
readelf -l "$tree/bin/busybox" | grep interpreter
qemu-aarch64 -L "$tree" "$tree/bin/busybox" sh -c 'echo "init shell OK"'
qemu-aarch64 -L "$tree" "$tree/sbin/e2fsck" -V
images=$(mktemp -d "$out/test.XXXXXXXX")
cd "$images"
truncate -s 32M ext.img
mke2fs -q -t ext4 -L Data -F ext.img
identity=$(qemu-aarch64 -L "$tree" "$tree/bin/busybox" blkid ext.img)
grep -Fq ' LABEL="Data"' <<<"$identity"
grep -Fq ' TYPE="ext4"' <<<"$identity"
tune2fs -c 1 -C 2 ext.img
qemu-aarch64 -L "$tree" "$tree/sbin/e2fsck" -p ext.img
qemu-aarch64 -L "$tree" "$tree/sbin/e2fsck" -p ext.img
truncate -s 256M fat.img
qemu-aarch64 -L "$tree" "$tree/bin/busybox" mkdosfs fat.img
readelf -d "$EVM_FSCK_OUT/fsck.fat" | grep NEEDED
qemu-aarch64 -L "$out/target" "$EVM_FSCK_OUT/fsck.fat" -n fat.img
printf '\0\0' | dd of=fat.img bs=1 seek=11 conv=notrunc status=none
sha256sum fat.img > before
if qemu-aarch64 -L "$out/target" "$EVM_FSCK_OUT/fsck.fat" -n fat.img; then exit 1; fi
sha256sum -c before
cd "$out"
if [[ "$images" == "$out"/test.???????? && "$(realpath "$images")" == "$images" ]]; then
    rm -rf --one-file-system -- "$images"
fi
echo "Filesystem smoke tests passed"
