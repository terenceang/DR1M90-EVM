#!/bin/bash
# Build the FSBL and U-Boot from the DR1M90 SDK V1.1 and pack BOOT.bin.
#   sw/boot/build.sh <sdk dir> [work dir]
# Uses build/HZ_DR1_B2B.bit and writes BOOT.bin and boot.scr to build/.
# The SDK is only read; sources are cloned into the work dir.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$(cd "${1:?usage: build.sh <sdk dir> [work dir]}" && pwd)
out=$(cd "$here/../.." && pwd)/build
bit=$out/HZ_DR1_B2B.bit
[ -f "$bit" ] || { echo "$bit is missing; build the FPGA design first" >&2; exit 1; }
work=${2:-$HOME/dr1m90-evm-build}
hpf=$here/../../hw/HZ_DR1_B2B.hpf
jobs=${JOBS:-$(nproc)}
fsbl_base=49f82c5
uboot_base=617860886d
bootargs='console=ttyS0,115200n8 console=tty1 loglevel=6 ${mtdparts} root=/dev/mmcblk1p2 rootwait rootfstype=ext4 rw init=/linuxrc'

mkdir -p "$work"; work=$(cd "$work" && pwd)
checkout() { # name commit
	[ -d "$work/$1" ] || git clone -q --shared --no-checkout "$sdk/$1" "$work/$1"
	git -C "$work/$1" checkout -q -f "$2"
	git -C "$work/$1" clean -qfdx
}
rm -rf "$work/hpf"; unzip -qo "$hpf" -d "$work/hpf"

# FSBL: DDR, clocks and pins come from the HPF; messages go to UART0
checkout fsbl $fsbl_base
cp "$hpf" "$work/design.hpf"  # the SDK makefile cannot take a path with spaces
fsbl=(make -C "$work/fsbl/solutions/demo/fsbl" CHIP=dr1m90 OUTPUT_DEV=UART0
	COMPILE_PREFIX="$sdk/toolchains/aarch64-bm/bin/aarch64-none-elf-"
	PLAT_DIR="$work/fsbl/solutions/boards/board_dr1x90")
"${fsbl[@]}" HPF_PATH="$work/design.hpf" hpf
"${fsbl[@]}"
"$sdk/toolchains/aarch64-bm/bin/aarch64-none-elf-strip" -o "$work/fsbl.elf" \
	"$work/fsbl/solutions/demo/fsbl/fsbl_dr1m90_PINMUX_MODE1.elf"

# U-Boot
checkout u-boot $uboot_base
cd "$work/u-boot"
git apply --whitespace=nowarn "$here/../uboot/hz-dr1-evm.patch"
cp "$work/hpf/HPFs/soc_plat_dts.h" arch/arm/dts/anlogic-dr1m90-hpf.h
export CROSS_COMPILE="$sdk/toolchains/aarch64-linux/bin/aarch64-linux-gnu-"
make -s O="$work/u-boot-out" anlogic_dr1m90_mmc_evb_defconfig
cat >> "$work/u-boot-out/.config" <<CFG
CONFIG_DEFAULT_DEVICE_TREE="anlogic-dr1m90-ad101-v20"
CONFIG_MTDPARTS_DEFAULT="mtdparts=alspinor:7M(boot),128k(scr),128k(env)"
CONFIG_BOOT_SCRIPT_OFFSET=0x500000
CONFIG_ENV_OFFSET=0x520000
CONFIG_AN_BOOTARGS="$bootargs"
CFG
make -s O="$work/u-boot-out" olddefconfig
make -s O="$work/u-boot-out" -j"$jobs" u-boot.bin tools
cp "$work/u-boot-out/u-boot.bin" "$work/u-boot.bin"

# BOOT.bin and the boot script
cp "$bit" "$work/design.bit"
cd "$work"
cat > boot.bif <<BIF
/* arch=dr1m90; split=false; format=BIN */
the_ROM_image:
{
	[bootloader, destination_cpu=apu-0, checksum=sha2] fsbl.elf
	[destination_device=pl, partition_owner=fsbl, encryption=none, checksum=sha2, load=0x200000] design.bit
	[destination_device=ps, destination_cpu=apu-0, org_endian, checksum=sha2, load=0x200000, exec=0x200000, partition_owner=fsbl] u-boot.bin
}
BIF
"$sdk/tools/bootgen/linux64/bin/albg" -w -log info -image boot.bif -arch dr1m90 -o BOOT.bin
u-boot-out/tools/mkimage -C none -A arm -T script -d "$here/boot.txt" boot.scr >/dev/null
# boot.scr is at 0x500000 in QSPI, so BOOT.bin must end before it
[ "$(stat -c %s BOOT.bin)" -le $((0x500000)) ] || { echo "BOOT.bin is too big" >&2; exit 1; }
cp BOOT.bin boot.scr "$out/"
ls -l "$out/BOOT.bin" "$out/boot.scr"
