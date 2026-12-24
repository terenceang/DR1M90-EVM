#!/bin/bash
# Build an independent eMMC check image without replacing the installed rootfs.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
work=${BR_WORK:-$HOME/dr1m90-evm-br}
cid=${EVM_EMMC_CID:-}
uuid=${EVM_DATA_UUID:-}
[[ "$cid" =~ ^[[:xdigit:]]{32}$ ]] || { echo "Set EVM_EMMC_CID for the target board" >&2; exit 2; }
[[ -z "$uuid" || "$uuid" =~ ^[[:xdigit:]]{8}(-[[:xdigit:]]{4}){3}-[[:xdigit:]]{12}$ ]] || { echo "Invalid EVM_DATA_UUID" >&2; exit 2; }
br="$work/buildroot-2025.02.21"
out="$work/fsck-out"
dest=${EVM_FSCK_OUT:-$repo/build/fsck}
mkimage=${MKIMAGE:-$repo/build/sw/tools/mkimage}
if [ ! -x "$mkimage" ]; then mkimage=$(command -v mkimage) || { echo "Build the PS or install u-boot-tools" >&2; exit 1; }; fi
export PATH="$work/tools/usr/bin:/usr/bin:/bin"
mkdir -p "$dest" "$out"
test -x "$br/output/target/bin/busybox"
cat "$repo/sw/buildroot/configs/hz_dr1_evm_defconfig" > "$out/fsck_defconfig"
echo BR2_PACKAGE_E2FSPROGS=y >> "$out/fsck_defconfig"
make -C "$br" O="$out" BR2_DEFCONFIG="$out/fsck_defconfig" defconfig
make -C "$br" O="$out" -j"${JOBS:-$(nproc)}" e2fsprogs dosfstools
tree=$(mktemp -d "$out/init.XXXXXXXX")
cd "$tree"
mkdir bin sbin dev proc sys tmp newroot etc lib
ln -s lib lib64
mkdir usr
ln -s ../lib usr/lib
ln -s ../lib usr/lib64
install -m755 "$repo/sw/buildroot/initramfs/init" init
printf '%s\n' "${cid,,}" > etc/emmc.cid
printf '%s\n' "${uuid,,}" > etc/data.uuid
install -m755 "$br/output/target/bin/busybox" bin/
for cmd in sh mount umount cat grep sleep sync reboot switch_root blkid; do
    ln -s busybox "bin/$cmd"
done
tools="$out/target"
install -m755 "$(find "$tools" -name e2fsck -type f -print -quit)" sbin/e2fsck
install -m755 "$tools/sbin/fsck.fat" "$dest/fsck.fat"
cp -L "$tools/lib/ld-linux-aarch64.so.1" lib/
copy_deps() {
    local soname file
    for soname in $(readelf -d "$1" | awk -F'[][]' '/NEEDED/{print $2}'); do
        if [ ! -f "lib/$soname" ]; then
            file=$(find "$tools/lib" "$tools/usr/lib" -name "$soname" -print -quit)
            cp -L "$file" "lib/$soname"
            copy_deps "lib/$soname"
        fi
    done
}
copy_deps bin/busybox
copy_deps sbin/e2fsck
"$out/host/bin/aarch64-linux-strip" --strip-unneeded sbin/e2fsck lib/* "$dest/fsck.fat"
ln -s /proc/mounts etc/mtab
find . -print0 | LC_ALL=C sort -z | cpio -0 -o -H newc --owner=0:0 | gzip -9 > "$out/check.cpio.gz"
"$mkimage" -A arm64 -O linux -T ramdisk -C gzip -n "DR1M90 offline e2fsck" \
    -d "$out/check.cpio.gz" "$dest/check.uimg"
cd "$dest"
sha256sum check.uimg fsck.fat > SHA256SUMS
sha256sum -c SHA256SUMS
echo "Test tree $tree"
