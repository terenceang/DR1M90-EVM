#!/bin/bash
set -eu
base=$(cd "$(dirname "$0")" && pwd)
cd "$1"
v=$2
m=arch/arm/mach-dr1m90
mkdir -p "$m/include/mach" board/anlogic/hz_dr1_evm
cp "$v"/arch/arm/dts/anlogic-dr1m90{.dts,.dtsi,-ad101-v20.dts,-hpf.h,-plat.h,-settings.h} arch/arm/dts/
cp "$v"/"$m"/include/mach/*.h "$m/include/mach/"
cp "$v"/"$m"/{psci.c,psci_helper.S,sysreset.c,sip.c,fpga_prog.c,crypto.c} "$m/"
cp "$v/include/fpga_prog.h" include/
cp "$v"/drivers/mmc/anlogic_sdhci.c drivers/mmc/
cp "$v"/drivers/spi/anlogic_qspi.{c,h} drivers/spi/
sed -i -e 's/#include <common.h>/#include <linux\/types.h>\n#include <asm\/global_data.h>\n#include <linux\/errno.h>/' \
 -e 's/dev_get_platdata/dev_get_plat/g;s/dev_get_parent_platdata/dev_get_parent_plat/g;s/\.platdata_auto_alloc_size/.plat_auto/g;s/\.priv_auto_alloc_size/.priv_auto/g;s/\.ofdata_to_platdata/.of_to_plat/g;s/\.platdata =/.plat =/g;s/U_BOOT_DEVICE(/U_BOOT_DRVINFO(/g' \
 "$m"/*.c drivers/mmc/anlogic_sdhci.c drivers/spi/anlogic_qspi.c
cp "$base/defconfig" configs/hz_dr1_evm_defconfig
cp "$base/board.c" "$base/standby.c" board/anlogic/hz_dr1_evm/
cp "$base/evm.h" include/configs/hz_dr1_evm.h
echo 'obj-y := board.o standby.o' >board/anlogic/hz_dr1_evm/Makefile
echo 'obj-y := psci.o psci_helper.o sysreset.o sip.o fpga_prog.o crypto.o' > "$m/Makefile"
cp "$base/Kconfig" "$m/"
if ! grep -q '^config ARCH_DR1M90' arch/arm/Kconfig; then
 sed -i '/^config ARCH_ZYNQMP$/i config ARCH_DR1M90\n\tbool "Anlogic DR1M90"\n\tselect ARM64\n\tselect DM\n\tselect CLK\n\tselect GICV3\n\tselect DM_SERIAL\n\tselect OF_CONTROL\n\tselect SYSRESET\n' arch/arm/Kconfig
 sed -i '/^source "arch\/arm\/mach-zynqmp\/Kconfig"/i source "arch/arm/mach-dr1m90/Kconfig"' arch/arm/Kconfig
 sed -i '/^machine-$(CONFIG_ARCH_ZYNQMP)/i machine-$(CONFIG_ARCH_DR1M90) += dr1m90' arch/arm/Makefile
 sed -i '3i dtb-$(CONFIG_ARCH_DR1M90) += anlogic-dr1m90-ad101-v20.dtb' arch/arm/dts/Makefile
 echo 'obj-$(CONFIG_ARCH_DR1M90) += anlogic_sdhci.o' >>drivers/mmc/Makefile
 echo 'obj-$(CONFIG_ARCH_DR1M90) += anlogic_qspi.o' >>drivers/spi/Makefile
fi
sed -i 's/armv8_switch_to_el1_m x4, x5, x6$/armv8_switch_to_el1_m x4, x5, x6, x7/' "$m/psci_helper.S"
sed -i '/^int __secure psci_features/i int dr1_psci_features(u32, u32) asm("psci_features");' "$m/psci.c"
sed -i 's/__secure psci_features(/__secure dr1_psci_features(/' "$m/psci.c"
sed -i '/case ARM_PSCI_0_2_FN_SYSTEM_RESET:/i\	case ARM_PSCI_0_2_FN_SYSTEM_OFF:' "$m/psci.c"
sed -i 's/bus->platdata/dev_get_plat(bus)/; /ret = clk_free/,+2d; /clk_free(/d; s/clk_disable(\&priv->clk)/clk_release_all(\&priv->clk, 1)/g' drivers/spi/anlogic_qspi.c
sed -i 's/u-boot,dm-pre-reloc;/bootph-all;/g; s/QSPI0: qspi@/QSPI0: spi@/' arch/arm/dts/anlogic-dr1m90{.dts,.dtsi,-ad101-v20.dts}
python3 - <<'PY'
from pathlib import Path
p=Path("arch/arm/include/asm/macro.h")
s=p.read_text()
if 'CONFIG_AN_ARMV8_IRQ' not in s:
    marker='SCR_EL3_RES1 | SCR_EL3_NS_EN)'
    assert marker in s
    p.write_text(s.replace(marker,marker+'\n#ifdef CONFIG_AN_ARMV8_IRQ\n\torr\t\\tmp, \\tmp, #4\n#endif',1))
p=Path('arch/arm/cpu/armv8/psci.S')
s=p.read_text()
if 'CONFIG_AN_ARMV8_IRQ' not in s:
    for irq in ('IRQ','FIQ'):
        line=next(l for l in s.splitlines() if irq+', Lower EL using AArch64' in l)
        s=s.replace(line,'#ifdef CONFIG_AN_ARMV8_IRQ\n\tb\tplat_int_handler\n#else\n'+line+'\n#endif')
    p.write_text(s)
PY
sed -i 's/Anlogic dr1m90 demo board/HZ-DR1-EVM (DR1M90, 1 GiB)/' arch/arm/dts/anlogic-dr1m90.dts

sed -i '0,/st,stm32mp1-dwmac/s//anlogic,dr1-gmac/' arch/arm/dts/anlogic-dr1m90.dtsi
cp "$base/dr1-eqos.h" drivers/net/
if ! grep -q dr1-eqos drivers/net/dwc_eth_qos.c; then
 sed -i '/^static const struct udevice_id eqos_ids/i #include "dr1-eqos.h"
 /^static const struct udevice_id eqos_ids/a\        { .compatible = "anlogic,dr1-gmac", .data = (ulong)\&dr1_cfg },
 ' drivers/net/dwc_eth_qos.c
fi
# Apply the EVM GPIO level on each host start, including usb reset.
usb=drivers/usb/host/dwc2.c
if ! grep -q dr1_usb_gpio "$usb"; then
 sed -i '/ret = dwc2_reset(dev);/i\
	if (IS_ENABLED(CONFIG_ARCH_DR1M90)) {\
		void *dr1_usb_gpio = (void *)0xf8411000;\
		writel(BIT(7), dr1_usb_gpio + 8);\
		setbits_le32(dr1_usb_gpio + 4, BIT(7));\
		mdelay(100);\
	}' "$usb"
 sed -i '/^static int _submit_control_msg(/,/^}/ {
 /int status_direction;/a\	ulong started = get_timer(0);
 s/while (ret == -EAGAIN);/while (ret == -EAGAIN \&\& get_timer(started) < 3000);/
 }' "$usb"
fi
