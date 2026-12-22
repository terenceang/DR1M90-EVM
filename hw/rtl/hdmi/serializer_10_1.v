// 10:1 DDR serializer. sclk is 5x pclk from the same PLL, edges aligned.
module serializer_10_1 (
    input  wire       pclk,
    input  wire       sclk,
    input  wire       rst,
    input  wire [9:0] d,     // bit 0 goes first
    output wire       q
);
    // d is captured in the middle of the pixel, two sclk after it changes
    reg       tog, t1, t2;
    reg [9:0] sh;
    always @(posedge pclk or posedge rst)
        if (rst) tog <= 1'b0;
        else     tog <= ~tog;
    always @(posedge sclk) begin
        t1 <= tog;
        t2 <= t1;
        sh <= (t1 != t2) ? d : {2'b00, sh[9:2]};
    end

    DR1_LOGIC_ODDR u_oddr (.clk(sclk), .rst(rst), .d0(sh[0]), .d1(sh[1]), .q(q));
endmodule
