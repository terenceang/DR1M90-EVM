// SPDX-License-Identifier: GPL-2.0+
/* HZ-DR1-EVM. FSBL configures the clocks, pinmux and RGMII bus. */
static int dr1_phy_enable(struct udevice *dev)
{
 void *gpio = (void *)0xf8411000;

 writel(BIT(8), gpio + 8);
 setbits_le32(gpio + 4, BIT(8));
 mdelay(100);
 return 0;
}

static int dr1_tx_phase(struct udevice *dev)
{
 /* This EVM needs the same phase at both 100 and 1000 Mbps. */
 clrsetbits_le32((void *)0xf8800140, 0x7f << 6, 0x51 << 6);
 return 0;
}

static struct eqos_ops dr1_ops = {
 .eqos_inval_desc = eqos_inval_desc_generic,
 .eqos_flush_desc = eqos_flush_desc_generic,
 .eqos_inval_buffer = eqos_inval_buffer_generic,
 .eqos_flush_buffer = eqos_flush_buffer_generic,
 .eqos_probe_resources = eqos_get_base_addr_dt,
 .eqos_remove_resources = eqos_null_ops,
 .eqos_stop_resets = eqos_null_ops,
 .eqos_start_resets = dr1_phy_enable,
 .eqos_stop_clks = eqos_null_ops,
 .eqos_start_clks = eqos_null_ops,
 .eqos_calibrate_pads = eqos_null_ops,
 .eqos_disable_calibration = eqos_null_ops,
 .eqos_set_tx_clk_speed = dr1_tx_phase,
 .eqos_get_enetaddr = eqos_null_ops,
};

static const struct eqos_config dr1_cfg = {
 .mdio_wait = 10,
 .swr_wait = 1000,
 .config_mac = EQOS_MAC_RXQ_CTRL0_RXQ0EN_ENABLED_AV,
 .config_mac_mdio = EQOS_MAC_MDIO_ADDRESS_CR_250_300,
 .axi_bus_width = EQOS_AXI_WIDTH_32,
 .interface = dev_read_phy_mode,
 .ops = &dr1_ops,
};
