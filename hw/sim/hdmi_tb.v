// Self-checking test of rtl/hdmi. Decodes the serial output and compares the picture.
//   iverilog -g2012 -o /tmp/hdmi_tb hw/sim/hdmi_tb.v hw/rtl/hdmi/*.v && vvp /tmp/hdmi_tb
`timescale 1ns/1ps
module DR1_LOGIC_ODDR (input clk, rst, d0, d1, output q);
    reg a = 0, b = 0;
    always @(posedge clk) begin a <= d0; b <= d1; end
    assign q = clk ? a : b;
endmodule

module hdmi_tb;
    reg pclk = 0, sclk = 0, locked = 0;
    // sclk first, so any race between the two clocks shows up
    always begin
        sclk = 1; pclk = 1;
        #1 sclk = 0; #1 sclk = 1; #1 sclk = 0; #1 sclk = 1; #1 sclk = 0; pclk = 0;
        #1 sclk = 1; #1 sclk = 0; #1 sclk = 1; #1 sclk = 0; #1;
    end

    reg  [11:0] ha = 16, hf = 3, hsw = 4, hb = 5, va = 8, vf = 2, vsw = 2, vb = 3;
    reg  [7:0]  ctrl = 8'd7;
    wire [2:0]  q; wire qc, ready, de, hs, vs; wire [23:0] rgb;
    reg         stream = 0;
    integer     px = 5;                       // starts mid-frame on purpose
    wire [23:0] pix = px * 24'h1F35B7 + 24'h5A;
    hdmi_top dut (.pclk(pclk), .sclk(sclk), .locked(locked),
        .timing({vb, vsw, vf, va, hb, hsw, hf, ha}), .ctrl(ctrl),
        .vdma_tdata(pix), .vdma_tvalid(stream), .vdma_tuser(px == 0), .vdma_tready(ready),
        .hdmi_d(q), .hdmi_clk(qc), .lcd_rgb(rgb), .lcd_hs(hs), .lcd_vs(vs), .lcd_de(de));
    always @(posedge pclk) if (stream && ready) px <= #0.1 (px == ha * va - 1) ? 0 : px + 1;

    // Receiver: align to the clock channel, then decode
    reg [9:0] s0, s1, s2, sc;
    always @(sclk) #0.5 begin
        s0 = {q[0], s0[9:1]}; s1 = {q[1], s1[9:1]}; s2 = {q[2], s2[9:1]}; sc = {qc, sc[9:1]};
        if (sc == 10'b0000011111) symbol(s0, s1, s2);
    end
    function [7:0] dec(input [9:0] c);
        reg [7:0] m;
        begin
            m = c[9] ? ~c[7:0] : c[7:0];
            dec = {m[7]^m[6], m[6]^m[5], m[5]^m[4], m[4]^m[3], m[3]^m[2], m[2]^m[1], m[1]^m[0], m[0]};
            if (!c[8]) dec[7:1] = ~dec[7:1];
        end
    endfunction
    function is_ctl(input [9:0] c);
        is_ctl = c == 10'b1101010100 || c == 10'b0010101011 || c == 10'b0101010100 || c == 10'b1010101011;
    endfunction

    integer errors = 0, good = 0, blue = 0, frames = 0, n = 0, i, bal0 = 0;
    reg expect_pic = 0, pvs = 0; reg [23:0] got, want;
    task symbol(input [9:0] b, g, r);
        begin
            if (is_ctl(b)) begin
                bal0 = 0;
                // ctl 00/01/10/11 = {vsync, hsync}
                if ((b == 10'b0101010100 || b == 10'b1010101011) != pvs) begin
                    pvs = !pvs;
                    if (pvs == ctrl[2]) begin
                        if (expect_pic && frames > 0 && n != ha * va) begin
                            errors = errors + 1; $display("frame has %0d pixels, want %0d", n, ha * va);
                        end
                        frames = frames + 1; n = 0;
                    end
                end
                if (!is_ctl(g) || !is_ctl(r)) errors = errors + 1;
            end else begin
                got = {dec(r), dec(g), dec(b)};
                want = n * 24'h1F35B7 + 24'h5A;
                for (i = 0; i < 10; i = i + 1) bal0 = bal0 + (b[i] ? 1 : -1);
                if (bal0 > 10 || bal0 < -10) begin errors = errors + 1; $display("DC balance %0d", bal0); end
                if (got == 24'h000040) blue = blue + 1;
                else if (got == want) good = good + 1;
                else begin errors = errors + 1; if (errors < 10) $display("pixel %0d: %h, want %h", n, got, want); end
                n = n + 1;
            end
        end
    endtask

    task run(input integer nframes, input want_pic);
        begin
            repeat (3 * (ha+hf+hsw+hb) * (va+vf+vsw+vb)) @(posedge pclk);  // settle
            good = 0; blue = 0; frames = 0; expect_pic = 1;
            repeat (nframes * (ha+hf+hsw+hb) * (va+vf+vsw+vb)) @(posedge pclk);
            expect_pic = 0;
            $display("%0dx%0d ctrl=%b: %0d frames, %0d good, %0d blue", ha, va, ctrl, frames, good, blue);
            if (frames < nframes - 1 || (want_pic ? (good < (nframes-1)*ha*va || blue) : (good || !blue)))
                errors = errors + 1;
        end
    endtask

    initial begin
        #50 locked = 1;
        run(4, 0);                                  // no stream: blue
        stream = 1; run(6, 1);                      // joins mid-frame
        stream = 0; repeat (37) @(posedge pclk);    // underrun, then recovery
        stream = 1; run(4, 1);
        ctrl = 0; repeat (20) @(posedge pclk);      // mode change, both syncs active low
        ha = 24; hf = 2; hsw = 3; hb = 7; va = 11; vf = 1; vsw = 3; vb = 2; px = 0; pvs = 1;
        ctrl = 1; run(5, 1);
        if (errors) begin $display("FAILED: %0d errors", errors); $fatal; end
        $display("PASSED"); $finish;
    end
endmodule
