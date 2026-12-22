create_clock -name pl_clk -period 40 [get_ports {pl_clk}]
derive_pll_clocks


set_clock_groups -exclusive \
    -group [get_clocks {design_0/design_0_ARM_Processor_System_0_Inst/ARM_Processor_System_02d012f09551_Inst/DR1_PHY_PROCESSOR_SYSTEM_Inst.p2f_clk0}] \
    -group [get_clocks {design_0/design_0_PLL_0_Inst/dr1_phy_pll_3a04da50d99b_Inst/u_DR1_PHY_PLL.clkc[0]}] \
    -group [get_clocks {design_0/design_0_PLL_0_Inst/dr1_phy_pll_3a04da50d99b_Inst/u_DR1_PHY_PLL.clkc[2]}] \
    -group [get_clocks {design_0/design_0_video_timing_generator_v01_1_Inst/video_timing_generator_v01_dd045705834d_Inst/dr1_pll_vtc_Inst/u_DR1_PHY_PLL.clkc[0] design_0/design_0_video_timing_generator_v01_1_Inst/video_timing_generator_v01_dd045705834d_Inst/dr1_pll_vtc_Inst/u_DR1_PHY_PLL.clkc[1]}] \
    -group [get_clocks {design_0/design_0_ARM_Processor_System_0_Inst/ARM_Processor_System_02d012f09551_Inst/DR1_PHY_PROCESSOR_SYSTEM_Inst.GEN_FCLK0}]

# Slow reset into vendor blocks whose video outputs are not used
set_false_path \
    -from [get_clocks {design_0/design_0_PLL_0_Inst/dr1_phy_pll_3a04da50d99b_Inst/u_DR1_PHY_PLL.clkc[4]}] \
    -to [get_clocks {design_0/design_0_video_timing_generator_v01_1_Inst/video_timing_generator_v01_dd045705834d_Inst/dr1_pll_vtc_Inst/u_DR1_PHY_PLL.clkc[0]}]
