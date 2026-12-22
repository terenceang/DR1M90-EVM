// TMDS 8b/10b encoder for one channel (DVI 1.0, section 3.2.2). Two clocks latency.
module tmds_encoder (
    input  wire       clk,
    input  wire       rst,
    input  wire       de,
    input  wire [1:0] ctl,   // sent while de is 0
    input  wire [7:0] d,
    output reg  [9:0] q      // bit 0 goes first
);
    function [3:0] ones(input [7:0] v);
        ones = v[0] + v[1] + v[2] + v[3] + v[4] + v[5] + v[6] + v[7];
    endfunction

    // Stage 1: fewest transitions
    wire       use_xnor = (ones(d) > 4) || (ones(d) == 4 && !d[0]);
    wire [8:0] m;
    genvar i;
    assign m[0] = d[0];
    generate for (i = 1; i < 8; i = i + 1) begin : g_m
        assign m[i] = m[i-1] ^ d[i] ^ use_xnor;
    end endgenerate
    assign m[8] = !use_xnor;

    reg              de_r;
    reg        [1:0] ctl_r;
    reg        [8:0] m_r;
    reg signed [4:0] diff;   // ones minus zeros in m_r[7:0]
    always @(posedge clk) begin
        de_r  <= de;
        ctl_r <= ctl;
        m_r   <= m;
        diff  <= $signed({ones(m[7:0]), 1'b0}) - 5'sd8;
    end

    // Stage 2: DC balance
    reg signed [4:0] cnt;
    wire same_sign = (cnt > 0 && diff > 0) || (cnt < 0 && diff < 0);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 0;
            q   <= 10'b1101010100;
        end else if (!de_r) begin
            cnt <= 0;
            case (ctl_r)
                2'b00: q <= 10'b1101010100;
                2'b01: q <= 10'b0010101011;
                2'b10: q <= 10'b0101010100;
                2'b11: q <= 10'b1010101011;
            endcase
        end else if (cnt == 0 || diff == 0) begin
            q   <= {~m_r[8], m_r[8], m_r[8] ? m_r[7:0] : ~m_r[7:0]};
            cnt <= m_r[8] ? cnt + diff : cnt - diff;
        end else if (same_sign) begin
            q   <= {1'b1, m_r[8], ~m_r[7:0]};
            cnt <= cnt + (m_r[8] ? 5'sd2 : 5'sd0) - diff;
        end else begin
            q   <= {1'b0, m_r[8], m_r[7:0]};
            cnt <= cnt - (m_r[8] ? 5'sd0 : 5'sd2) + diff;
        end
    end
endmodule
