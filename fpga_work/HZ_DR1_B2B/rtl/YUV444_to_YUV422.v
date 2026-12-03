`timescale 1ns/1ps


module YUV444_to_YUV422 (
    input               I_clk       ,
    input               I_rst_n     ,
    input               I_img_vsync ,
    input               I_img_hsync ,    
    input               I_img_de    ,
    input [7:0]         I_img_Y     ,
    input [7:0]         I_img_Cb    ,
    input [7:0]         I_img_Cr    ,
    output reg [15:0]   O_YUV422    ,
    output reg          O_img_vsync ,
    output reg          O_img_hsync ,    
    output reg          O_img_de    
);
    
    reg even_pixel;

    always @(posedge I_clk or negedge I_rst_n) begin
        if (!I_rst_n) begin
            even_pixel <= 1'b1;
        end else if (I_img_de) begin
            even_pixel <= ~even_pixel;
        end
    end

    reg [7:0]  Cb_r, Cr_r;

    always @(*) begin
        if (even_pixel && I_img_de) begin
            Cb_r <= I_img_Cb;
            Cr_r <= I_img_Cr;
        end else begin
            Cb_r <= Cb_r;
            Cr_r <= Cr_r;
        end
    end

    always @(posedge I_clk or negedge I_rst_n) begin
        if (!I_rst_n) begin
            O_YUV422 <= 'd0;
        end else begin
            O_YUV422 <= even_pixel ? {I_img_Y, Cb_r} : {I_img_Y, Cr_r};
        end
    end

    always @(posedge I_clk or negedge I_rst_n) begin
        if (!I_rst_n) begin
            O_img_vsync <= 1'b0;
            O_img_hsync <= 1'b0;
            O_img_de    <= 1'b0;
        end else begin
            O_img_vsync <= I_img_vsync;
            O_img_hsync <= I_img_hsync;
            O_img_de    <= I_img_de;            
        end
    end


endmodule


