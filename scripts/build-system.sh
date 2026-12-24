#!/bin/bash
# WSL side of build-system.ps1. The FPGA build must have passed timing.
set -euo pipefail
cd "$(dirname "$0")/.."
test -s build/HZ_DR1_B2B.bit || { echo "Run scripts/build-fpga.ps1 first" >&2; exit 1; }
awk '/^SWNS:|^HWNS:/ {if ($2+0 < 0) exit 1; seen[$1]=1}
     END {if (!seen["SWNS:"] || !seen["HWNS:"]) exit 1}' build/HZ_DR1_B2B_phy.ts
export EVM_ROOTFS_OUT="$PWD/build/rootfs" EVM_FSCK_OUT="$PWD/build/fsck"
bash scripts/build-ps.sh
bash scripts/build-rootfs.sh
bash tests/test-rootfs.sh
build/sw/tools/mkimage -A arm64 -O linux -T ramdisk -C gzip -n "HZ-DR1-EVM Buildroot" \
    -d build/rootfs/rootfs.cpio.gz build/rootfs/rootfs.uimg
files=(sw/BOOT.bin sw/kernel.bin sw/dtb.bin rootfs/rootfs.ext2.gz rootfs/rootfs.cpio.gz rootfs/rootfs.uimg)
if [ -n "${EVM_EMMC_CID:-}" ]; then
    bash scripts/build-fsck.sh
    files+=(fsck/check.uimg)
fi
bash tests/test-ps.sh
(cd build/rootfs && sha256sum -c SHA256SUMS)
mkdir -p build/system
cd build
for file in "${files[@]}"; do cp "$file" system/; done
if [ -z "${EVM_EMMC_CID:-}" ]; then rm -f system/check.uimg; fi
sha256sum "${files[@]}" | sed -E 's|  [^/]+/|  |' >system/SHA256SUMS
cd system
sha256sum -c SHA256SUMS
echo "System images: $PWD"
