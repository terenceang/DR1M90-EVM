/************************************************************\
**	Copyright (c) 2012-2025 Anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Build time: Jan 16 2026 16:41:36
**	TD version	:	6.2.178840
************************************************************/
`timescale 1 ns / 1 ps
module design_0_axi_addr_cfg_0
(
  input   [31:0]                Trans_Length,
  output  [31:0]                WR_DDR_Addr_Begin,
  output  [31:0]                WR_DDR_Addr_End,
  output  [31:0]                RD_DDR_Addr_Begin,
  output  [31:0]                RD_DDR_Addr_End,
  input                         S_AXI_ACLK,
  input                         S_AXI_ARESETN,
  input   [4:0]                 S_AXI_AWADDR,
  input   [2:0]                 S_AXI_AWPROT,
  input                         S_AXI_AWVALID,
  output                        S_AXI_AWREADY,
  input   [31:0]                S_AXI_WDATA,
  input   [3:0]                 S_AXI_WSTRB,
  input                         S_AXI_WVALID,
  output                        S_AXI_WREADY,
  output  [1:0]                 S_AXI_BRESP,
  output                        S_AXI_BVALID,
  input                         S_AXI_BREADY,
  input   [4:0]                 S_AXI_ARADDR,
  input   [2:0]                 S_AXI_ARPROT,
  input                         S_AXI_ARVALID,
  output                        S_AXI_ARREADY,
  output  [31:0]                S_AXI_RDATA,
  output  [1:0]                 S_AXI_RRESP,
  output                        S_AXI_RVALID,
  input                         S_AXI_RREADY
);

  axi_addr_cfg_623842a4f9dc
  #(
      .C_S_AXI_DATA_WIDTH(32),
      .C_S_AXI_ADDR_WIDTH(5)
  )axi_addr_cfg_623842a4f9dc_Inst
  (
      .Trans_Length(Trans_Length),
      .WR_DDR_Addr_Begin(WR_DDR_Addr_Begin),
      .WR_DDR_Addr_End(WR_DDR_Addr_End),
      .RD_DDR_Addr_Begin(RD_DDR_Addr_Begin),
      .RD_DDR_Addr_End(RD_DDR_Addr_End),
      .S_AXI_ACLK(S_AXI_ACLK),
      .S_AXI_ARESETN(S_AXI_ARESETN),
      .S_AXI_AWADDR(S_AXI_AWADDR),
      .S_AXI_AWPROT(S_AXI_AWPROT),
      .S_AXI_AWVALID(S_AXI_AWVALID),
      .S_AXI_AWREADY(S_AXI_AWREADY),
      .S_AXI_WDATA(S_AXI_WDATA),
      .S_AXI_WSTRB(S_AXI_WSTRB),
      .S_AXI_WVALID(S_AXI_WVALID),
      .S_AXI_WREADY(S_AXI_WREADY),
      .S_AXI_BRESP(S_AXI_BRESP),
      .S_AXI_BVALID(S_AXI_BVALID),
      .S_AXI_BREADY(S_AXI_BREADY),
      .S_AXI_ARADDR(S_AXI_ARADDR),
      .S_AXI_ARPROT(S_AXI_ARPROT),
      .S_AXI_ARVALID(S_AXI_ARVALID),
      .S_AXI_ARREADY(S_AXI_ARREADY),
      .S_AXI_RDATA(S_AXI_RDATA),
      .S_AXI_RRESP(S_AXI_RRESP),
      .S_AXI_RVALID(S_AXI_RVALID),
      .S_AXI_RREADY(S_AXI_RREADY)
  );
endmodule
