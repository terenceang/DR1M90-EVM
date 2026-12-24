#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH=/usr/bin:/bin
export EVM_UBOOT_PROFILE=${1:-lean}
case "$EVM_UBOOT_PROFILE" in full|lean) ;; *) echo 'Expected lean or full' >&2; exit 2;; esac
sdk=${2:-${DR1_SDK:-$HOME/dr1m90_sdk/sdk}}
export EVM_OUT=$PWD/build/uboot-$EVM_UBOOT_PROFILE
mkdir -p "$EVM_OUT"
test -s build/HZ_DR1_B2B.bit || { echo "Build the FPGA first" >&2; exit 1; }
work=$(mktemp -d "$HOME/uboot-evm.XXXXXXXX")
echo "$work"
bash sw/boot/build.sh "$sdk" "$work" > "$EVM_OUT/build.log" 2>&1 || { tail -20 "$EVM_OUT/build.log"; exit 1; }
cp "$work/u-boot.bin" "$work/fsbl.elf" "$work/u-boot-out/dts/dt.dtb" "$EVM_OUT/"
cp "$work/u-boot-out/.config" "$EVM_OUT/uboot.config"
cd "$EVM_OUT"
for cmd in MMC SF USB DHCP TFTPBOOT FAT EXT4 BOOTM SOURCE SAVEENV CRC32; do
    grep -qx "CONFIG_CMD_${cmd}=y" uboot.config
done
grep -qx 'CONFIG_BOOT_SCRIPT_OFFSET=0x500000' uboot.config
grep -qx 'CONFIG_ENV_OFFSET=0x520000' uboot.config
grep -qx 'CONFIG_ENV_IS_IN_SPI_FLASH=y' uboot.config
grep -qx 'CONFIG_OF_STDOUT_PATH="serial0:115200n8"' uboot.config
grep -q 'root=/dev/mmcblk1p2 ' uboot.config
if [ "$EVM_UBOOT_PROFILE" = lean ] && grep -Eq '^CONFIG_(CMD_UBIFS|CMD_NAND|EFI_LOADER)=y' uboot.config; then exit 1; fi
sha256sum u-boot.bin BOOT.bin boot.scr fsbl.elf dt.dtb uboot.config > SHA256SUMS
sha256sum -c SHA256SUMS
wc -c u-boot.bin BOOT.bin
