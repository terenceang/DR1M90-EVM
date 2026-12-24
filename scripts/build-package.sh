#!/bin/bash
# Package the verified base processor build for boards with the same eMMC layout.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
cd "$repo"
sdk=${DR1_SDK:-$HOME/dr1m90_sdk/sdk}
work=${BR_WORK:-$HOME/dr1m90-evm-br}
export PATH="$work/tools/usr/bin:$work/tools/usr/sbin:/usr/sbin:/usr/bin:/bin"
export LC_ALL=C TZ=UTC
export EVM_ROOTFS_OUT="$repo/build/package-inputs/rootfs"
export EVM_FSCK_OUT="$repo/build/package-inputs/fsck"
unset EVM_EMMC_CID EVM_DATA_UUID
test -x "$sdk/tools/genimage" || { echo "Missing SDK genimage" >&2; exit 1; }
for tool in mkfs.fat fsck.fat mcopy e2fsck cpio; do
    command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
bash tests/test-ps.sh
case ${1:-} in
    '') bash scripts/build-rootfs.sh
        bash tests/test-rootfs.sh
        bash scripts/build-fsck.sh ;;
    --reuse-inputs) ;;
    *) echo "Usage: $0 [--reuse-inputs]" >&2; exit 2 ;;
esac
(cd "$EVM_ROOTFS_OUT" && sha256sum -c SHA256SUMS)
(cd "$EVM_FSCK_OUT" && sha256sum -c SHA256SUMS)

# Work on a Linux filesystem. No mounts, block devices or root access needed.
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
mkdir input root
cp "$repo"/build/sw/{kernel.bin,dtb.bin} "$EVM_FSCK_OUT/check.uimg" input/
truncate -s 32M input/boot.fat
mkfs.fat --invariant -F 16 -n BOOT -h 64 input/boot.fat
touch -t 200001010000 input/{kernel.bin,dtb.bin,check.uimg}
mcopy -m -i input/boot.fat input/{kernel.bin,dtb.bin,check.uimg} ::/
gzip -dc "$EVM_ROOTFS_OUT/rootfs.ext2.gz" | dd of=input/rootfs.ext4 bs=1M conv=sparse status=none
test "$(stat -c %s input/rootfs.ext4)" = 2147483648
"$sdk/tools/genimage" --config "$repo/sw/boot/mmc-image.cfg"
mv images base_evm
cp "$repo/build/sw/BOOT.bin" base_evm/
(cd base_evm && sha256sum BOOT.bin mmc_image.bin >SHA256SUMS)
bash "$repo/tests/test-package.sh" "$tmp/base_evm"
python3 - <<'PY'
from zipfile import ZipFile, ZIP_DEFLATED
with ZipFile("base_evm.zip", "w", ZIP_DEFLATED) as z:
    for name in ("BOOT.bin", "mmc_image.bin", "SHA256SUMS"):
        z.write("base_evm/" + name)
PY
out=$repo/build/base_evm
mkdir -p "$out"
for file in BOOT.bin mmc_image.bin SHA256SUMS; do
    cp "base_evm/$file" "$out/$file.new"
    mv -f "$out/$file.new" "$out/$file"
done
cp base_evm.zip "$out.zip.new"
mv -f "$out.zip.new" "$out.zip"
echo "Factory files: $out and $out.zip"
