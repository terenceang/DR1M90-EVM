
module fifo_to_axi_stream_eea3cc6efae6 #(
    parameter DATA_WIDTH = 64,
    parameter HSIZE = 800,
    parameter RGB_MODE = 565
)(
    input  wire                    clk,
    input  wire                    rst_n,
        
    // FIFO interface
    input  wire [DATA_WIDTH-1:0]   fifo_dout,
    input  wire                    fifo_aempty,
    input  wire                    fifo_empty_flag,
    input  wire [15:0]             fifo_data_count,
    output wire                    fifo_rd_en,
    // cam vsync
    input  wire                    vsync,

    input wire                     cam_hs,

    // AXI Stream interface
    output wire  [DATA_WIDTH-1:0]   m_axis_tdata,
    output wire                     m_axis_tvalid,
    output wire                     m_axis_tlast,
    input  wire                     m_axis_tready,
    output wire                     s2mm_fsync 
);
    
`pragma protect begin
// vdma 会在fsync的下降沿开始处理每一帧
assign s2mm_fsync = vsync;

// 根据fifo状态，把tvalid拉高。fifo不为空的时候拉高tvalid
reg trans_flag;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        trans_flag <= 1'b0;
    end else begin
        if (fifo_empty_flag) begin
            trans_flag <= 1'b0;
        end else begin
            trans_flag <= 1'b1;       
         end
    end
end
assign m_axis_tvalid = trans_flag && !fifo_empty_flag;
// 根据tvalid 和 tready的状态，决定fifo读使能
assign fifo_rd_en = trans_flag && m_axis_tready && !fifo_empty_flag;
// 根据fifo rd信号更新tvalid
assign m_axis_tdata  = fifo_rd_en? fifo_dout:{DATA_WIDTH{1'b0}} ;

// 每一行结尾应该有一个tlast信号，因此要计数已发送的数据量
// 在X_MAX时发送tlast信号，在Href=1时清零计数，保证每一行都重新开始发
// rgb565因为两个字节一个像素，fifo输入为16位，输出64位，所以x_max = HSIZE/4 - 2
// rgb888因为三个字节一个像素，fifo输入为24位，输出48位，所以x_max = HSIZE/2 - 2
localparam X_MAX = (RGB_MODE == 565)? (HSIZE/4-2):(HSIZE/4-2);
reg [15:0] x_cnt;
reg tlast_t;
assign m_axis_tlast = tlast_t && m_axis_tvalid;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        tlast_t <= 1'b0;
        x_cnt         <= 1'b0;
    end else begin
    if (fifo_rd_en == 1'b1) begin
        if (x_cnt == X_MAX) begin
            x_cnt <= 16'd0; 
            tlast_t <= 1'b1;
        end else begin
            tlast_t <= 1'b0; 
            x_cnt <= x_cnt + 1'b1;     
         end
    end else begin 
        if (cam_hs == 1'b1) begin
            tlast_t <= 1'b0;
            x_cnt <= 16'd0;
        end
    end
end
end
`pragma protect end
endmodule
