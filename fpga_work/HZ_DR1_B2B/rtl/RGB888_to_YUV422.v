`timescale 1ns/1ps


module RGB888_to_YUV422 (
    input               I_clk       ,
    input               I_rst_n     ,
    input               I_img_vsync ,
    input               I_img_hsync ,    
    input               I_img_de    ,
//    input [7:0]         I_img_red   ,
//    input [7:0]         I_img_green ,
//    input [7:0]         I_img_blue  ,
    input [23:0]        I_img_rgb,
    output [15:0]       O_YUV422    ,
    output              O_img_vsync ,
    output              O_img_hsync ,    
    output              O_img_de        
);

    wire               img_vsync ;
    wire               img_hsync ;
    wire               img_de    ;
    wire [7:0]         img_Y     ;
    wire [7:0]         img_Cb    ;
    wire [7:0]         img_Cr    ;

    RGB_to_YUV u_RGB_to_YUV(
        .I_clk          (I_clk       ),
        .I_rst_n        (I_rst_n     ),
        .I_img_vsync    (I_img_vsync ),
        .I_img_hsync    (I_img_hsync ),
        .I_img_de       (I_img_de    ),
        .I_img_red      (I_img_rgb[23:16]   ),
        .I_img_green    (I_img_rgb[15:8] ),
        .I_img_blue     (I_img_rgb[7:0]  ),
        .O_img_vsync    (img_vsync   ),
        .O_img_hsync    (img_hsync   ),
        .O_img_de       (img_de      ),
        .O_img_Y        (img_Y       ),
        .O_img_Cb       (img_Cb      ),
        .O_img_Cr       (img_Cr      )
    );    

    YUV444_to_YUV422 u_YUV444_to_YUV422(
        .I_clk          (I_clk       ),
        .I_rst_n        (I_rst_n     ),
        .I_img_vsync    (img_vsync   ),
        .I_img_hsync    (img_hsync   ),    
        .I_img_de       (img_de      ),
        .I_img_Y        (img_Y       ),
        .I_img_Cb       (img_Cb      ),
        .I_img_Cr       (img_Cr      ),
        .O_YUV422       (O_YUV422    ),
        .O_img_vsync    (O_img_vsync ),
        .O_img_hsync    (O_img_hsync ),    
        .O_img_de       (O_img_de    )
    );
        

endmodule