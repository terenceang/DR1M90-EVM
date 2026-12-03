/************************************************************\
**	Copyright (c) 2012-2025 Anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Build time: Jan 19 2026 15:43:01
**	TD version	:	6.2.178840
************************************************************/
///////////////////////////////////////////////////////////////////////////////
//	Input frequency:                50.0 MHZ
//	Clock multiplication factor: 2
//	Clock division factor:       1
//	Clock information:
//		Clock name	| Frequency 	| Phase shift 
//		C0        	| 100.000000   MHZ	    |  0.0000 DEG 
//		C1        	| 24.000000   MHZ	    |  0.0000 DEG 
//		C2        	| 150.000000   MHZ		|  0.0000 DEG 
//		C3        	| 75.000000   MHZ		|  0.0000 DEG 
//		C4        	| 25.000000   MHZ		|  0.0000 DEG 
//		C5        	| 50.000000   MHZ		|  0.0000 DEG 
///////////////////////////////////////////////////////////////////////////////
`timescale 1 ns / 100 fs 

module design_0_PLL_0
(
  input                         refclk,
  output                        clk0_out,
  output                        clk1_out,
  output                        clk2_out,
  output                        clk3_out,
  output                        clk4_out,
  output                        clk5_out,
  output                        lock
);
  wire							  clk0_buf;
DR1_LOGIC_BUFG bufg_feedback (
 .i(clk0_buf), 
 .o(clk0_out) 
 ); 

 
 
 
 
 


  dr1_phy_pll_3a04da50d99b
  #(
      .FBKCLK("CLKC0_EXT"),
      .REFCLK_DIV(1),
      .FBCLK_DIV(2),
      .CLKC0_FPHASE(0),
      .CLKC1_FPHASE(0),
      .CLKC2_FPHASE(0),
      .CLKC3_FPHASE(0),
      .CLKC4_FPHASE(0),
      .CLKC5_FPHASE(0),
      .CLKC0_CPHASE(11),
      .CLKC1_CPHASE(49),
      .CLKC2_CPHASE(7),
      .CLKC3_CPHASE(15),
      .CLKC4_CPHASE(47),
      .CLKC5_CPHASE(23),
      .CLKC0_DIV(12),
      .CLKC1_DIV(50),
      .CLKC2_DIV(8),
      .CLKC3_DIV(16),
      .CLKC4_DIV(48),
      .CLKC5_DIV(24),
      .CLKC0_DUTY_INT(6),
      .CLKC1_DUTY_INT(25),
      .CLKC2_DUTY_INT(4),
      .CLKC3_DUTY_INT(8),
      .CLKC4_DUTY_INT(24),
      .CLKC5_DUTY_INT(12),
      .CLKC0_ENABLE("ENABLE"),
      .CLKC1_ENABLE("ENABLE"),
      .CLKC2_ENABLE("ENABLE"),
      .CLKC3_ENABLE("ENABLE"),
      .CLKC4_ENABLE("ENABLE"),
      .CLKC5_ENABLE("ENABLE"),
      .FIN("50.0"),
      .FEEDBK_MODE("NORMAL"),
      .PLL_USR_RST("DISABLE"),
      .PLL_FEED_TYPE("EXTERNAL"),
      .LPF_RES(2),
      .LPF_CAP(2),
      .ICP_CUR(12),
      .GMC_GAIN(2),
      .FRAC_ENABLE("DISABLE"),
      .DITHER_ENABLE("DISABLE"),
      .SDM_FRAC(0),
      .SSC_AMP(0.0000),
      .MPHASE_ENABLE("DISABLE"),
      .DYN_PHASE_PATH_SEL("DISABLE"),
      .DYN_FPHASE_EN("DISABLE"),
      .CLKC0_FPHASE_RSTSEL(0),
      .CLKC1_FPHASE_RSTSEL(0),
      .CLKC2_FPHASE_RSTSEL(0),
      .CLKC3_FPHASE_RSTSEL(0),
      .CLKC4_FPHASE_RSTSEL(0),
      .CLKC5_FPHASE_RSTSEL(0),
      .CLKC0_DUTY50("ENABLE"),
      .CLKC1_DUTY50("ENABLE"),
      .CLKC2_DUTY50("ENABLE"),
      .CLKC3_DUTY50("ENABLE"),
      .CLKC4_DUTY50("ENABLE"),
      .CLKC5_DUTY50("ENABLE"),
      .INTPI(1),
      .SSC_ENABLE("DISABLE"),
      .SSC_MODE("DOWN"),
      .SSC_FREQ_DIV(0),
      .SSC_RNGE(0),
      .HIGH_SPEED_EN("DISABLE")
  )dr1_phy_pll_3a04da50d99b_Inst
  (
      .clk6_en(1'b0),
      .clk6_out(),
      .clkb6_out(),
      .refclk(refclk),
      .ssc_en(1'b0),
      .ext_freq_mod_val(17'b00000000000000000),
      .ext_freq_mod_en(1'b0),
      .ext_freq_mod_clk(1'b0),
	  .clkc_rst(2'b00),
      .fbclk(clk0_out),
      .drp_rdata(),
      .drp_rdy(),
      .drp_err(),
      .drp_wdata(8'b00000000),
      .drp_addr(8'b00000000),
      .drp_wr(1'b0),
      .drp_rd(1'b0),
      .drp_sel(1'b0),
      .drp_rstn(1'b1),
      .drp_clk(1'b0),
      .cps_step(2'b00),
      .psclksel(3'b000),
      .psdone(),
      .psstep(1'b0),
      .psdown(1'b0),
      .psclk(1'b0),
      .pllpd(1'b0),
      .reset(1'b0),
      .wakeup(1'b0),
      .refclk_rst(1'b0),
      .clk0_en(1'b1),
      .clkb0_out(),
      .clk0_out(clk0_buf),
      .clk1_en(1'b1),
      .clkb1_out(),
      .clk1_out(clk1_out),
      .clk2_en(1'b1),
      .clkb2_out(),
      .clk2_out(clk2_out),
      .clk3_en(1'b1),
      .clkb3_out(),
      .clk3_out(clk3_out),
      .clk4_en(1'b1),
      .clkb4_out(),
      .clk4_out(clk4_out),
      .clk5_en(1'b1),
      .clkb5_out(),
      .clk5_out(clk5_out),
      .lock(lock)
  );
endmodule
