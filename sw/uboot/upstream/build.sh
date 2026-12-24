#!/bin/bash
# SPDX-License-Identifier: GPL-2.0+
set -euo pipefail
repo=$(cd "$(dirname "$0")/../../.." && pwd)
base=$repo/sw/uboot/upstream
cache=${UBOOT_CACHE:-$HOME/.cache/dr1m90-evm}
sdk=${DR1_SDK:-$HOME/dr1m90_sdk/sdk}
export PATH=/usr/bin:/bin
# Set SOURCE_DATE_EPOCH externally for timestamp-controlled rebuilds.
mkdir -p "$cache"
cache=$(cd "$cache" && pwd -P)
work=$(mktemp -d "$cache/build.XXXXXXXX")
echo "Source and objects under $work"
cd "$work"
mkdir src
fetch() {
    local file=$1 url=$2 digest=$3
    if [ ! -s "$cache/$file" ]; then
        curl -fsSL "$url" -o "$file"
        echo "$digest  $file" | sha256sum -c -
        mv "$file" "$cache/$file"
    fi
    echo "$digest  $cache/$file" | sha256sum -c -
}

# Use the same Bootlin compiler as Buildroot even on a PS-only checkout.
host=${BR_WORK:-$HOME/dr1m90-evm-br}/buildroot-2025.02.21/output/host/bin
if [ -z "${CROSS_COMPILE:-}" ] && [ ! -x "$host/aarch64-linux-gcc" ]; then
    tc=aarch64--glibc--stable-2024.05-1
    host=$cache/$tc/bin
    if [ ! -x "$host/aarch64-linux-gcc" ]; then
        fetch "$tc.tar.xz" "https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/$tc.tar.xz" \
            b0fad860eb94b503a56d66ca8b9ba06d2d4826943e37ebd1d7217423f6ea5bb2
        tar xf "$cache/$tc.tar.xz"
        mv "$tc" "$cache/"
    fi
fi
export CROSS_COMPILE=${CROSS_COMPILE:-$host/aarch64-linux-}
command -v "${CROSS_COMPILE}gcc" >/dev/null || { echo "Check CROSS_COMPILE" >&2; exit 1; }
fetch u-boot-2026.10.tgz https://codeload.github.com/u-boot/u-boot/tar.gz/refs/tags/v2026.10 \
    f943a88389c8fd70a6b0d061a88267465e143c7ca6ea2b75837ab20f5b60c739
tar xzf "$cache/u-boot-2026.10.tgz" --strip-components=1 -C src
v=$work/vendor
bash "$base/../vendor/prepare.sh" "${EVM_UBOOT_SOURCE:-$sdk/u-boot}" "$v"
bash "$base/prepare.sh" "$work/src" "$v"
make -s -C src O="$work/out" hz_dr1_evm_defconfig
make -s -C src O="$work/out" -j"${JOBS:-10}"
grep -q '^CONFIG_HUSH_PARSER=y' out/.config
grep -q '^CONFIG_CMD_FS_GENERIC=y' out/.config
grep -q '^CONFIG_AN_WDT_SOFT_REBOOT=y' out/.config
for opt in ARM64 CMD_GO CMD_MMC CMD_EXT4 CMD_FAT CMD_BOOTM CMD_CRC32 CMD_SF LZ4 GZIP LEGACY_IMAGE_FORMAT DWC_ETH_QOS PHY_MOTORCOMM CMD_DHCP CMD_TFTPBOOT CMD_USB USB_STORAGE USB_DWC2 CMD_SAVEENV ENV_IS_IN_SPI_FLASH; do
 grep -qx "CONFIG_${opt}=y" out/.config
done
grep -qx CONFIG_ENV_OFFSET=0x520000 out/.config
grep -qx CONFIG_ENV_SIZE=0x20000 out/.config
# sw/boot/build.sh checks the actual packaged size for the selected PL.
test -s out/u-boot.bin
"${CROSS_COMPILE}nm" out/u-boot > out/symbols
grep -q ' T psci_cpu_on_64$' out/symbols
grep -q ' T psci_system_off$' out/symbols
grep -q ' T psci_system_reset$' out/symbols
grep -q ' t fpga_prog_svc$' out/symbols
dest=${UBOOT_OUT:-$repo/build/uboot-upstream}
mkdir -p "$dest/tools"
cp out/tools/mkimage "$dest/tools/"
"${CROSS_COMPILE}gcc" -c "$base/handoff.S" -o out/handoff.o
"${CROSS_COMPILE}ld" -Ttext=0x1000000 -e _start --gc-sections out/handoff.o out/arch/arm/cpu/armv8/cache.o -o out/handoff
"${CROSS_COMPILE}nm" out/handoff | grep -E '^0000000001000000 T _start$'
"${CROSS_COMPILE}objcopy" -O binary out/handoff "$dest/handoff.bin"
cp out/u-boot.bin out/u-boot.dtb out/u-boot out/.config "$dest/"
cd "$dest"
sha256sum u-boot.bin u-boot.dtb handoff.bin > SHA256SUMS
sha256sum -c SHA256SUMS

# Keep failed builds for diagnosis. Only remove this invocation's scratch tree.
if [[ ${KEEP_BUILD:-0} != 1 && "$work" == "$cache"/build.???????? &&
      -d "$work" && ! -L "$work" && "$(realpath "$work")" == "$work" ]]; then
 rm -rf --one-file-system -- "$work"
fi
