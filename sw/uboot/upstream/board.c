// SPDX-License-Identifier: GPL-2.0+
#include <init.h>
#include <fdt_support.h>
#include <fdtdec.h>
#include <asm/armv8/mmu.h>
#include <asm/global_data.h>
#include <asm/io.h>
#include <asm/system.h>
DECLARE_GLOBAL_DATA_PTR;
#define DEVICE (PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) | PTE_BLOCK_NON_SHARE | PTE_BLOCK_PXN | PTE_BLOCK_UXN)
static struct mm_region dr1_regions[] = {
 { .virt = 0, .phys = 0, .size = 0x40000000, .attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) | PTE_BLOCK_INNER_SHARE },
 { .virt = 0x61000000, .phys = 0x61000000, .size = 0x200000, .attrs = DEVICE },
 { .virt = 0x80000000, .phys = 0x80000000, .size = 0x80000000, .attrs = DEVICE },
 { 0 }
};
struct mm_region *mem_map = dr1_regions;
int dram_init(void)
{
 gd->ram_size = 0x40000000;
 return 0;
}
int board_init(void)
{
 return 0;
}
int arch_cpu_init(void)
{
 if (current_el() == 3)
  setbits_le32((void *)0xf8804000, 1);
 return 0;
}

/* Preserve this EVM's vendor Ethernet address on the active Linux port. */
int ft_board_setup(void *fdt, struct bd_info *bd)
{
 static const u8 mac[] = { 0xe0, 0x78, 0xa3, 0x01, 0x02, 0x03 };
 int node = fdt_path_offset(fdt, "ethernet0");
 const fdt32_t *handle;
 int phy, len;

 if (node < 0)
  return 0;
 /* Correct the old vendor phase only on this board's port 0 PHY. */
 handle = fdt_getprop(fdt, node, "phy-handle", &len);
 if (handle && len == sizeof(*handle)) {
  phy = fdt_node_offset_by_phandle(fdt, fdt32_to_cpu(*handle));
  if (phy >= 0 && fdtdec_get_int(fdt, phy, "reg", -1) == 7 &&
      fdtdec_get_int(fdt, phy, "phase-1000M", 0) == 0x621) {
   int ret = fdt_setprop_inplace_u32(fdt, phy, "phase-1000M", 0x1461);
   if (ret)
    return ret;
  }
 }

 if (fdt_getprop(fdt, node, "local-mac-address", NULL) ||
     fdt_getprop(fdt, node, "mac-address", NULL))
  return 0;
 return fdt_setprop(fdt, node, "local-mac-address", mac, sizeof(mac));
}
