#!/bin/bash
# Read back both images and compare each payload with its verified build input.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
pkg=${1:-$repo/build/base_evm}
work=${BR_WORK:-$HOME/dr1m90-evm-br}
export PATH="$work/tools/usr/bin:$work/tools/usr/sbin:/usr/sbin:/usr/bin:/bin"
inputs=$repo/build/package-inputs
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$pkg"
sha256sum -c SHA256SUMS
cmp BOOT.bin "$repo/build/sw/BOOT.bin"
test "$(stat -c %s BOOT.bin)" -le $((0x500000))
python3 - <<'PY'
import struct
from pathlib import Path
image = Path("mmc_image.bin")
with image.open("rb") as f:
    mbr = f.read(512)
assert mbr[510:] == b"\x55\xaa"
parts = [struct.unpack_from("<B3xB3xII", mbr, 446 + i*16) for i in range(4)]
assert parts == [(128, 14, 64, 65536), (0, 131, 65600, 4194304),
                 (0, 131, 4268032, 13049856), (0, 0, 0, 0)], parts
assert image.stat().st_size == 4259904 * 512 < parts[2][2] * 512
PY
dd if=mmc_image.bin of="$tmp/boot.fat" bs=32K skip=1 count=1024 status=none
fsck.fat -n "$tmp/boot.fat"
mcopy -i "$tmp/boot.fat" ::kernel.bin ::dtb.bin ::check.uimg "$tmp/"
for file in kernel.bin dtb.bin; do cmp "$tmp/$file" "$repo/build/sw/$file"; done
cmp "$tmp/check.uimg" "$inputs/fsck/check.uimg"
tail -c +65 "$tmp/check.uimg" | gzip -dc | (cd "$tmp" && cpio -id --quiet etc/emmc.cid etc/data.uuid)
for file in "$tmp"/etc/{emmc.cid,data.uuid}; do test -f "$file" && test -z "$(cat "$file")" || exit 1; done
dd if=mmc_image.bin of="$tmp/root.ext4" bs=1M iflag=skip_bytes skip=33587200 conv=sparse status=none
gzip -dc "$inputs/rootfs/rootfs.ext2.gz" | cmp - "$tmp/root.ext4"
e2fsck -fn "$tmp/root.ext4"
test "$(debugfs -R 'cat /etc/hostname' "$tmp/root.ext4" 2>/dev/null)" = HZ-DR1-EVM
echo "Package verified. Image ends after p2, before data."
