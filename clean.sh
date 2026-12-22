#!/bin/bash
# ./clean.sh                  remove build/ and the FPGA run files
# ./clean.sh --all [work dir] also remove the FSBL, U-Boot and kernel work dir (run on Linux)
# Close TD first. Sources and the SDK are never touched.
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--all) ;; *) sed -n 2,4p "$0"; exit 1 ;; esac
rm -rf build hw/HZ_DR1_B2B_Runs hw/log hw/design_0/.ipName.customize
rm -f hw/.design.recent hw/.recent_user_depot.ini hw/11.txt hw/22.txt hw/design_0/design_0.violation hw/*.log hw/*.logw
if [ "${1:-}" = --all ]; then
	work=${2:-$HOME/dr1m90-evm-build}
	# only what the build scripts create, in case the work dir holds anything else
	(cd "$work" 2>/dev/null && rm -rf linux out busybox fsbl u-boot u-boot-out hpf design.hpf design.bit \
		fsbl.elf u-boot.bin boot.bif bootgen.log BOOT.bin boot.scr kernel.bin dtb.bin) || true
	rmdir "$work" 2>/dev/null || true
fi
echo cleaned
