#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$1
work=$2
profile=$3
case "$profile" in
    full|lean)
        bash "$here/prepare.sh" "${EVM_UBOOT_SOURCE:-$sdk/u-boot}" "$work/u-boot"
        cd "$work/u-boot"
        if [ "$profile" = lean ]; then git apply "$here/lean.patch"; fi
        ;;
    legacy)
        git clone -qs --no-checkout "$sdk/u-boot" "$work/u-boot"
        cd "$work/u-boot"
        git checkout -q --detach 617860886d
        git apply --whitespace=nowarn "$here/hz-dr1-evm.patch"
        unzip -p "$work/design.hpf" HPFs/soc_plat_dts.h > arch/arm/dts/anlogic-dr1m90-hpf.h
        ;;
    *) echo "Unknown vendor profile: $profile" >&2; exit 2 ;;
esac
export CROSS_COMPILE="$sdk/toolchains/aarch64-linux/bin/aarch64-linux-gnu-"
make -s O="$work/u-boot-out" anlogic_dr1m90_mmc_evb_defconfig
if [ "$profile" = legacy ]; then
    cat >> "$work/u-boot-out/.config" <<'CFG'
CONFIG_DEFAULT_DEVICE_TREE="anlogic-dr1m90-ad101-v20"
CONFIG_MTDPARTS_DEFAULT="mtdparts=alspinor:7M(boot),128k(scr),128k(env)"
CONFIG_BOOT_SCRIPT_OFFSET=0x500000
CONFIG_ENV_OFFSET=0x520000
CONFIG_AN_BOOTARGS="console=ttyS0,115200n8 console=tty1 loglevel=6 ${mtdparts} root=/dev/mmcblk1p2 rootwait rootfstype=ext4 rw init=/linuxrc"
CFG
    make -s O="$work/u-boot-out" olddefconfig
fi
make -s O="$work/u-boot-out" -j"${JOBS:-$(nproc)}" u-boot.bin tools
