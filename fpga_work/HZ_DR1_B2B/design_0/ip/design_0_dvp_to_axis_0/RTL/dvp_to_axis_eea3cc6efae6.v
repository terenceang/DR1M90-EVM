
module dvp_to_axis_eea3cc6efae6
#(
    parameter HSIZE = 800,
    parameter VSIZE = 480,
    parameter RGB_MODE = 565,
    
    parameter DATA_WIDTH = (RGB_MODE == 565)?64:48  // 565时位宽为64，rgb888时位宽为48
)
(
    
    input aclk,
    input rst_n,
    
    input     wire              cam_pclk ,
    input     wire              cam_vsync ,
    input     wire              cam_href ,
    input     wire        [7:0] cam_data ,
    
    // AXI Stream interface
    output wire  [DATA_WIDTH-1:0]         m_axis_tdata,
    output wire                 m_axis_tvalid,
    output wire                 m_axis_tlast,
    input  wire                 m_axis_tready,
    output                      s2mm_fsync 
    
   );
   
wire rst = ~rst_n;

// Instantiate the module  
wire                                      DataValid; 
wire    [15:0]                            DataPixel; 
wire                                      DataVs; 
wire                                      DataHs;
 DVP_Capture_eea3cc6efae6 DVP_Capture_inst (  
    .Rst_p         (rst               ), 
    .PCLK          (cam_pclk          ), 
    .Vsync         (cam_vsync         ), 
    .Href          (cam_href          ), 
    .Data          (cam_data          ), 
    .ImageState    (), 
    .DataValid     (DataValid         ), 
    .DataPixel     (DataPixel         ), 
    .DataHs        (DataHs            ), 
    .DataVs        (DataVs            ), 
    .Xaddr         (), 
    .Yaddr         ()
); 
 
// Instantiate the module 
wire    [(DATA_WIDTH - 1):0]              fifo_dout; 
wire                                      fifo_aempty; 
wire                                      fifo_empty_flag;  
wire                                      vsync; 
wire                                      fifo_rd_en; 

// vs 用于fifo reset 和 stream中计数清零
wire vs_to_fifo = ~DataVs;

reg r1_href;
always @(posedge aclk or negedge rst_n) begin
    if (rst_n == 0) begin
        r1_href <= 1'b0;
    end else begin
        r1_href <= DataHs;
    end
end
wire href =  ({r1_href, DataHs} == 2'b01)?1'b1:1'b0;

//localparam WRITE_FIFO_WIDTH = (RGB_MODE == 565)?16:24;
//localparam READ_FIFO_WIDTH  = (RGB_MODE == 565)?64:48;
//localparam WRITE_FIFO_DEPTH = (RGB_MODE == 565)?16:24;
//localparam READ_FIFO_DEPTH  = (RGB_MODE == 565)?64:48;

soft_fifo_dvp_eea3cc6efae6
  #(
      .COMMON_CLK_EN(0),
      .MEMORY_TYPE(0),
      .RST_TYPE(1),
      .DATA_WIDTH_W(16),
      .ADDR_WIDTH_W(11),
      .DATA_WIDTH_R(64),
      .ADDR_WIDTH_R(9),
      .DOUT_INITVAL(64'h0),
      .OUTREG_EN("NOREG"),
      .SHOW_AHEAD_EN(1),
      .AL_FULL_NUM(3),
      .AL_EMPTY_NUM(2),
      .RDUSEDW_WIDTH(10),
      .WRUSEDW_WIDTH(12),
      .ASYNC_RST_SYNC_RELS(1),
      .SYNC_STAGE(2)
  )soft_fifo_dvp_Inst
  (
      .rst(vs_to_fifo),
      .di(DataPixel),
      .clkr(aclk),
      .re(fifo_rd_en),
      .clkw(cam_pclk),
      .we(DataValid),
      .dout(fifo_dout),
      .empty_flag(fifo_empty_flag),
      .aempty(fifo_aempty),
      .full_flag(),
      .afull(),
      .valid(fifo_valid),
      .overflow(),
      .underflow(),
      .wr_success(),
      .rdusedw(),
      .wrusedw(),
      .wr_rst_done(),
      .rd_rst_done()
  );

fifo_to_axi_stream_eea3cc6efae6 #( 
    .DATA_WIDTH    (DATA_WIDTH    ), 
    .HSIZE         (HSIZE         ), 
    .RGB_MODE      (RGB_MODE      ) 
) 
u_fifo_to_axi_stream (  
    .clk                (aclk               ), 
    .rst_n              (rst_n              ), 
    .fifo_dout          (fifo_dout          ), 
    .fifo_aempty        (fifo_aempty        ), 
    .fifo_empty_flag    (fifo_empty_flag    ), 
    .vsync              (vs_to_fifo         ), 
    .cam_hs             (href               ),
    .m_axis_tready      (m_axis_tready      ), 
    .fifo_rd_en         (fifo_rd_en         ), 
    .m_axis_tdata       (m_axis_tdata       ), 
    .m_axis_tvalid      (m_axis_tvalid      ), 
    .m_axis_tlast       (m_axis_tlast       ), 
    .s2mm_fsync         (s2mm_fsync         )
); 

endmodule

