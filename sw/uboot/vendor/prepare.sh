#!/bin/bash
# Clone the pinned Anlogic source in a fresh build directory for both ports.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
src=$1
dest=$2
ref=de1741347080a54cacf9e0417a66b157b3aca694
if ! git -C "$src" cat-file -e "$ref^{commit}" 2>/dev/null; then
    cache=${UBOOT_CACHE:-$HOME/.cache/dr1m90-evm}
    mkdir -p "$cache"
    if [ ! -d "$cache/anlogic.git" ]; then
        git clone -qs --bare "$src" "$cache/anlogic.git"
    fi
    src=$cache/anlogic.git
    if ! git -C "$src" cat-file -e "$ref^{commit}" 2>/dev/null; then
        git -C "$src" fetch --no-tags https://gitee.com/anlogic/uboot.git refs/tags/SDK_2026.02:refs/tags/SDK_2026.02
    fi
fi
git clone -qs --no-checkout "$src" "$dest"
git -C "$dest" checkout -q --detach "$ref"
git -C "$dest" apply "$here/hz-dr1-evm-2026.02.patch"
unzip -p "$here/../../../hw/HZ_DR1_B2B.hpf" HPFs/soc_plat_dts.h > "$dest/arch/arm/dts/anlogic-dr1m90-hpf.h"
