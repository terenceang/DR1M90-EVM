#!/bin/bash
# Build the SDK FSBL and selected U-Boot, then pack BOOT.bin.
#   sw/boot/build.sh <sdk dir> [fresh work dir]
# Uses build/HZ_DR1_B2B.bit and writes BOOT.bin and boot.scr to build/boot-<profile>/.
# The SDK is only read; sources are cloned into the work dir.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=$(cd "${1:?usage: build.sh <sdk dir> [fresh work dir]}" && pwd)
repo=$(cd "$here/../.." && pwd)
profile=${EVM_UBOOT_PROFILE:-upstream}
out=${EVM_OUT:-$repo/build/boot-$profile}
mkdir -p "$out"
out=$(cd "$out" && pwd)
bit=$repo/build/HZ_DR1_B2B.bit
uboot=$repo/sw/uboot
[ -f "$bit" ] || { echo "$bit is missing; build the FPGA design first" >&2; exit 1; }
work=${2:-$(mktemp -d "$HOME/dr1m90-boot.XXXXXXXX")}
mkdir -p "$work"; work=$(cd "$work" && pwd)
echo "Build tree: $work"
bash "$repo/sw/fsbl/build.sh" "$sdk" "$work"
if [ "$profile" = upstream ]; then
    DR1_SDK="$sdk" UBOOT_OUT="$work/u-boot-out" bash "$uboot/upstream/build.sh"
else
    bash "$uboot/vendor/build.sh" "$sdk" "$work" "$profile"
fi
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
if [ "$profile" = upstream ]; then
    cp u-boot-out/{handoff.bin,u-boot.dtb} "$out/"
fi
ls -l "$out/BOOT.bin" "$out/boot.scr"
