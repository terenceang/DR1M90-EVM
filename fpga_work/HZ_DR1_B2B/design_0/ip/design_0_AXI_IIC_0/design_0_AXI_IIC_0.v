/************************************************************\
**	Copyright (c) 2012-2025 Anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Build time: Jan 16 2026 16:41:20
**	TD version	:	6.2.178840
************************************************************/
`timescale 1ns/100ps
module design_0_AXI_IIC_0
(
  input                         aclk,
  input                         aresetn,
  input   [7:0]                 us_axi_awaddr,
  input                         us_axi_awvalid,
  output                        us_axi_awready,
  input   [31:0]                us_axi_wdata,
  input                         us_axi_wvalid,
  output                        us_axi_wready,
  output  [1:0]                 us_axi_bresp,
  output                        us_axi_bvalid,
  input                         us_axi_bready,
  input   [7:0]                 us_axi_araddr,
  input                         us_axi_arvalid,
  output                        us_axi_arready,
  output  [31:0]                us_axi_rdata,
  output  [1:0]                 us_axi_rresp,
  output                        us_axi_rvalid,
  input                         us_axi_rready,
  output                        i2c_int,
  output                        ds_i2c_scl_o,
  output                        ds_i2c_sda_o,
  input                         ds_i2c_scl_i,
  input                         ds_i2c_sda_i,
  output                        ds_i2c_sda_t,
  output                        ds_i2c_scl_t
);

  axi_iic_972385162f0d
  #(
      .AL_FIFO_DEPTH(8)
  )axi_iic_972385162f0d_Inst
  (
      .aclk(aclk),
      .aresetn(aresetn),
      .us_axi_awaddr(us_axi_awaddr),
      .us_axi_awvalid(us_axi_awvalid),
      .us_axi_awready(us_axi_awready),
      .us_axi_wdata(us_axi_wdata),
      .us_axi_wvalid(us_axi_wvalid),
      .us_axi_wready(us_axi_wready),
      .us_axi_bresp(us_axi_bresp),
      .us_axi_bvalid(us_axi_bvalid),
      .us_axi_bready(us_axi_bready),
      .us_axi_araddr(us_axi_araddr),
      .us_axi_arvalid(us_axi_arvalid),
      .us_axi_arready(us_axi_arready),
      .us_axi_rdata(us_axi_rdata),
      .us_axi_rresp(us_axi_rresp),
      .us_axi_rvalid(us_axi_rvalid),
      .us_axi_rready(us_axi_rready),
      .i2c_int(i2c_int),
      .ds_i2c_scl_o(ds_i2c_scl_o),
      .ds_i2c_sda_o(ds_i2c_sda_o),
      .ds_i2c_scl_i(ds_i2c_scl_i),
      .ds_i2c_sda_i(ds_i2c_sda_i),
      .ds_i2c_sda_t(ds_i2c_sda_t),
      .ds_i2c_scl_t(ds_i2c_scl_t)
  );
endmodule
