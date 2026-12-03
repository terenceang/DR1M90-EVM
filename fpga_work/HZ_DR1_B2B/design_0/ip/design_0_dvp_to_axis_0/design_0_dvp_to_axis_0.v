/************************************************************\
**	Copyright (c) 2012-2025 Anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Build time: Jan 16 2026 16:41:00
**	TD version	:	6.2.178840
************************************************************/
module design_0_dvp_to_axis_0
(
  input                         aclk,
  input                         rst_n,
  input                         cam_pclk,
  input                         cam_vsync,
  input                         cam_href,
  input   [7:0]                 cam_data,
  output  [63:0]                m_axis_tdata,
  output                        m_axis_tvalid,
  output                        m_axis_tlast,
  input                         m_axis_tready,
  output                        s2mm_fsync
);

  dvp_to_axis_eea3cc6efae6
  #(
      .HSIZE(800),
      .VSIZE(480),
      .RGB_MODE(565),
      .DATA_WIDTH(64)
  )dvp_to_axis_eea3cc6efae6_Inst
  (
      .aclk(aclk),
      .rst_n(rst_n),
      .cam_pclk(cam_pclk),
      .cam_vsync(cam_vsync),
      .cam_href(cam_href),
      .cam_data(cam_data),
      .m_axis_tdata(m_axis_tdata),
      .m_axis_tvalid(m_axis_tvalid),
      .m_axis_tlast(m_axis_tlast),
      .m_axis_tready(m_axis_tready),
      .s2mm_fsync(s2mm_fsync)
  );
endmodule
