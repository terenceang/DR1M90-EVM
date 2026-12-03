`timescale 1ns/1ps

module RGB_to_YUV(
    input           I_clk       ,
    input           I_rst_n     ,

    input           I_img_vsync ,
    input           I_img_hsync ,
    input           I_img_de    ,
    input [7:0]     I_img_red   ,
    input [7:0]     I_img_green ,
    input [7:0]     I_img_blue  ,

    output          O_img_vsync ,
    output          O_img_hsync ,
    output          O_img_de    ,
    output [7:0]    O_img_Y     ,
    output [7:0]    O_img_Cb    ,
    output [7:0]    O_img_Cr    

);

    //--------------------------------------------
    /*********************************************
    //Refer to full/pc range YCbCr format
        Y   =  R*0.299 + G*0.587 + B*0.114
        Cb  = -R*0.169 - G*0.331 + B*0.5   + 128
        Cr  =  R*0.5   - G*0.419 - B*0.081 + 128
    --->      
        Y   = (76 *R + 150*G + 29 *B)>>8
        Cb  = (-43*R - 84 *G + 128*B + 32768)>>8
        Cr  = (128*R - 107*G - 20 *B + 32768)>>8
    **********************************************/
    //-------------------------------------------------------
    //s1
    reg [15:0]  img_red_r0, img_red_r1, img_red_r2;
    reg [15:0]  img_green_r0, img_green_r1, img_green_r2;
    reg [15:0]  img_blue_r0, img_blue_r1, img_blue_r2;

    always @(posedge I_clk) begin
        img_red_r0   <= I_img_red   * 8'd76;
        img_red_r1   <= I_img_red   * 8'd43;  
        img_red_r2   <= I_img_red   * 8'd128;
        img_green_r0 <= I_img_green * 8'd150;
        img_green_r1 <= I_img_green * 8'd84;
        img_green_r2 <= I_img_green * 8'd107;
        img_blue_r0  <= I_img_blue  * 8'd29;
        img_blue_r1  <= I_img_blue  * 8'd128;
        img_blue_r2  <= I_img_blue  * 8'd20;
    end

    //-------------------------------------------------------
    //s2
    reg [15:0]  img_Y_r0;   
    reg [15:0]  img_Cb_r0; 
    reg [15:0]  img_Cr_r0;

    always@(posedge I_clk) begin
        img_Y_r0  <= img_red_r0  + img_green_r0 + img_blue_r0;
        img_Cb_r0 <= img_blue_r1 - img_red_r1   - img_green_r1 +  16'd32768;
        img_Cr_r0 <= img_red_r2  - img_green_r2 - img_blue_r2  +  16'd32768;
    end

    //-------------------------------------------------------
    //s3
    reg [7:0] img_Y_r1; 
    reg [7:0] img_Cb_r1; 
    reg [7:0] img_Cr_r1; 

    always@(posedge I_clk) begin
        img_Y_r1  <= img_Y_r0[15:8];
        img_Cb_r1 <= img_Cb_r0[15:8];
        img_Cr_r1 <= img_Cr_r0[15:8]; 
    end

    //-------------------------------------------------------

    reg [2:0]   img_vsync_r;
    reg [2:0]   img_hsync_r;
    reg [2:0]   img_de_r;

    always @(posedge I_clk or negedge I_rst_n) begin
        if (!I_rst_n) begin
            img_vsync_r <= 'd0;
            img_hsync_r <= 'd0;
            img_de_r    <= 'd0;
        end else begin
            img_vsync_r <= {img_vsync_r[1:0], I_img_vsync};
            img_hsync_r <= {img_hsync_r[1:0], I_img_hsync};
            img_de_r    <= {img_de_r[1:0], I_img_de};
        end
    end

    assign O_img_vsync = img_vsync_r[2];
    assign O_img_hsync = img_hsync_r[2];
    assign O_img_de    = img_de_r[2];
    assign O_img_Y     = O_img_de ? img_Y_r1 : 8'd0;
    assign O_img_Cb    = O_img_de ? img_Cb_r1 : 8'd0;
    assign O_img_Cr    = O_img_de ? img_Cr_r1 : 8'd0;


endmodule








