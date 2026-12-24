#!/bin/bash
# Build in Linux, publish one matched set after all checks pass.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
sdk=${1:-${DR1_SDK:-$HOME/dr1m90_sdk/sdk}}
sdk=$(cd "$sdk" && pwd)
export EVM_UBOOT_PROFILE=upstream
export PATH=/usr/bin:/bin
work=$(mktemp -d "$HOME/dr1m90-ps.XXXXXXXX")
echo "Build tree: $work"
export EVM_OUT="$work/images"
mkdir -p "$EVM_OUT/tools"
for stage in boot linux; do
    log="$EVM_OUT/$stage.log"
    if ! bash "$repo/sw/$stage/build.sh" "$sdk" "$work" > "$log" 2>&1; then
        tail -30 "$log" >&2
        echo "See $log" >&2
        exit 1
    fi
    echo "$stage built"
done
cd "$EVM_OUT"
cp "$work"/{fsbl.elf,u-boot.bin} .
cp "$work/design.bit" HZ_DR1_B2B.bit
cp "$work/design.hpf" HZ_DR1_B2B.hpf
cp "$work/u-boot-out/tools/mkimage" "$work/out/scripts/dtc/dtc" tools/
cp "$work/out/.config" kernel.config
cp "$work/u-boot-out/.config" uboot.config
tools/dtc -q -I dtb -O dts dtb.bin -o board.dts
sha256sum BOOT.bin boot.scr kernel.bin dtb.bin fsbl.elf u-boot.bin u-boot.dtb handoff.bin \
    HZ_DR1_B2B.bit HZ_DR1_B2B.hpf uboot.config kernel.config > SHA256SUMS
bash "$repo/tests/test-ps.sh" "$EVM_OUT"
mkdir -p "$repo/build/sw"
cp -R . "$repo/build/sw/"
(cd "$repo/build/sw" && sha256sum -c SHA256SUMS)
echo "Processor images: $repo/build/sw"
