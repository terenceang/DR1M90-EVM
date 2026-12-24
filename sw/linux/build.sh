#!/bin/bash
# Build kernel.bin and dtb.bin from the DR1M90 SDK V1.1 kernel plus this project's patch.
#   sw/linux/build.sh <sdk dir> [work dir]
# Writes both files to build/linux/. Keep the work dir on a Linux file system: the kernel
# has file names that differ only in case.
# The SDK is only read; the kernel is cloned into the work dir. Needs mkimage and lz4.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$(cd "${1:?usage: build.sh <sdk dir> [work dir]}" && pwd)
repo=$(cd "$here/../.." && pwd)
out=${EVM_OUT:-$repo/build/linux}
mkdir -p "$out"; out=$(cd "$out" && pwd)
work=${2:-$HOME/dr1m90-evm-build}
base=799180e4dc84342f9ec7bd013f6c45000ade3e9c
dts=anlogic/anlogic-dr1m90-ad101-v20.dtb

mkdir -p "$work"; work=$(cd "$work" && pwd)
[ -d "$work/linux" ] || git clone -q --shared --no-checkout "$sdk/linux" "$work/linux"
cd "$work/linux"
git checkout -q -f $base && git clean -qfd
git apply --whitespace=nowarn "$here/hz-dr1-evm.patch"
cp "$here/splash.ppm" drivers/video/logo/logo_linux_clut224.ppm  # the boot logo

export KBUILD_BUILD_USER=build KBUILD_BUILD_HOST=dr1m90-evm  # keep your names out of the kernel
export ARCH=arm64 CROSS_COMPILE="$sdk/toolchains/aarch64-linux/bin/aarch64-linux-gnu-"
export PATH="$work/u-boot-out/tools:$repo/build/sw/tools:$PATH"
make -s O="$work/out" anlogic_dr1m90_defconfig
make -s O="$work/out" -j"${JOBS:-$(nproc)}" Image $dts
boot=$work/out/arch/arm64/boot
lz4 -q -f -9 "$boot/Image" "$boot/Image.lz4"
"${MKIMAGE:-mkimage}" -A arm64 -O linux -T kernel -C lz4 -a 0x00400000 -e 0x00400000 -n Linux \
	-d "$boot/Image.lz4" "$work/kernel.bin" >/dev/null
cp "$boot/dts/$dts" "$work/dtb.bin"
mkdir -p "$out"; cp "$work/kernel.bin" "$work/dtb.bin" "$out/"
ls -l "$out/kernel.bin" "$out/dtb.bin"
