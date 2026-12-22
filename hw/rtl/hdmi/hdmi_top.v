// Video output: timing generator, VDMA stream alignment and TMDS (DVI signalling).
// Clocks and timing come from the registers of the timing block in design_0, so
// Linux sets the resolution. The LCD port carries the same picture.
module hdmi_top (
    input  wire        pclk,
    input  wire        sclk,          // 5x pclk
    input  wire        locked,
    input  wire [95:0] timing,        // {vback,vsync,vfront,vactive,hback,hsync,hfront,hactive}
    input  wire [7:0]  ctrl,          // [0] run [1] hsync active high [2] vsync active high

    input  wire [23:0] vdma_tdata,    // {R,G,B}
    input  wire        vdma_tvalid,
    input  wire        vdma_tuser,    // first pixel of a frame
    output wire        vdma_tready,

    output wire [2:0]  hdmi_d,
    output wire        hdmi_clk,

    output wire [23:0] lcd_rgb,
    output wire        lcd_hs,        // active low
    output wire        lcd_vs,        // active low
    output wire        lcd_de
);
    // Stop at once, start in step with pclk
    reg [2:0] rst_sr;
    always @(posedge pclk or negedge locked)
        if (!locked) rst_sr <= 3'b111;
        else         rst_sr <= {rst_sr[1:0], ~ctrl[0]};
    wire rst = rst_sr[2];

    // The registers are stable while rst is released
    wire [11:0] h_active = timing[11:0],  h_front = timing[23:12];
    wire [11:0] h_sync   = timing[35:24], h_back  = timing[47:36];
    wire [11:0] v_active = timing[59:48], v_front = timing[71:60];
    wire [11:0] v_sync   = timing[83:72], v_back  = timing[95:84];

    // Registered sums, to keep the counters fast. Order: sync, back, active, front.
    reg [11:0] h_start, h_end, h_last, v_start, v_end, v_last;
    always @(posedge pclk) begin
        h_start <= h_sync + h_back;
        h_end   <= h_start + h_active;
        h_last  <= h_end + h_front - 1'b1;
        v_start <= v_sync + v_back;
        v_end   <= v_start + v_active;
        v_last  <= v_end + v_front - 1'b1;
    end

    reg [11:0] h, v;
    reg        hs, vs, h_act, v_act, first_line;
    always @(posedge pclk or posedge rst) begin
        if (rst) begin
            h <= 0; v <= 0;
            hs <= 0; vs <= 0; h_act <= 0; v_act <= 0; first_line <= 0;
        end else begin
            if (h == h_last) begin
                h <= 0;
                v <= (v == v_last) ? 12'd0 : v + 1'b1;
            end else
                h <= h + 1'b1;
            hs         <= h < h_sync;
            h_act      <= h >= h_start && h < h_end;
            vs         <= v < v_sync;
            v_act      <= v >= v_start && v < v_end;
            first_line <= v == v_start;
        end
    end
    wire active = h_act && v_act;
    reg  active_r;
    always @(posedge pclk) active_r <= active;
    wire sof = active && !active_r && first_line;

    // Start each frame on the VDMA's first pixel; dark blue when there is none.
    // While out of step, drop pixels until the next first pixel is waiting.
    reg  synced;
    wire start = sof && vdma_tvalid && vdma_tuser;
    wire show  = start || (synced && active && !sof);
    wire drain = !synced && !active && vdma_tvalid && !vdma_tuser;
    assign vdma_tready = !rst && (show || drain);
    always @(posedge pclk or posedge rst)
        if (rst)      synced <= 1'b0;
        else if (sof) synced <= start;

    reg [23:0] rgb;
    reg        de, hs_r, vs_r;
    always @(posedge pclk) begin
        rgb  <= !active ? 24'h0 : (show && vdma_tvalid) ? vdma_tdata : 24'h000040;
        de   <= active;
        hs_r <= hs;
        vs_r <= vs;
    end
    assign lcd_rgb = rgb;
    assign lcd_de  = de;
    assign lcd_hs  = ~hs_r;
    assign lcd_vs  = ~vs_r;

    wire [9:0] b, g, r;
    wire [1:0] sync = {vs_r ~^ ctrl[2], hs_r ~^ ctrl[1]};
    tmds_encoder u_b (.clk(pclk), .rst(rst), .de(de), .ctl(sync),  .d(rgb[7:0]),   .q(b));
    tmds_encoder u_g (.clk(pclk), .rst(rst), .de(de), .ctl(2'b00), .d(rgb[15:8]),  .q(g));
    tmds_encoder u_r (.clk(pclk), .rst(rst), .de(de), .ctl(2'b00), .d(rgb[23:16]), .q(r));

    serializer_10_1 u_s0 (.pclk(pclk), .sclk(sclk), .rst(rst), .d(b), .q(hdmi_d[0]));
    serializer_10_1 u_s1 (.pclk(pclk), .sclk(sclk), .rst(rst), .d(g), .q(hdmi_d[1]));
    serializer_10_1 u_s2 (.pclk(pclk), .sclk(sclk), .rst(rst), .d(r), .q(hdmi_d[2]));
    serializer_10_1 u_sc (.pclk(pclk), .sclk(sclk), .rst(rst), .d(10'b0000011111), .q(hdmi_clk));
endmodule
