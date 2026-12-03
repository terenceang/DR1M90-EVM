module system_top (
    input  wire        pl_clk,

    input  wire        cam_pclk,
    input  wire        cam_vsync,
    input  wire        cam_href,
    input  wire [7:0]  cam_data,
    output wire        cam_rst_n,
    output wire        cam_pwdn,
    output wire        cam_xclk,

    output wire        lcd_vs,  
    output wire        lcd_hs,  
    output wire        lcd_de,  
    output wire [7:0]  lcd_r,  
    output wire [7:0]  lcd_g,  
    output wire [7:0]  lcd_b, 
    output wire        lcd_pwm, 
    output wire        lcd_clk, 
    output wire        lcd_rst, 
    
    inout  wire        t_pen,
    inout  wire        t_cs,
    
    output wire [2:0]  hdmi_d, 
    output wire        hdmi_clk,
    input  wire        hdmi_hpd,

    input  wire        UART1_uart1_rx_in,
    output wire        UART1_uart1_tx_out,
    inout  wire        I2C0_i2c0_scl_io,    // CAM
    inout  wire        I2C0_i2c0_sda_io,
    inout  wire        I2C1_i2c1_scl_io,
    inout  wire        I2C1_i2c1_sda_io,
    inout  wire        AXI_IIC_0_ds_i2c_sda_io,
    inout  wire        AXI_IIC_0_ds_i2c_scl_io,

    inout  wire        gbc_key,
    inout  wire        gbc_led,
    inout  wire        pl_led0,
    inout  wire        pl_led1,
    input  wire        pl_reset,
    inout  wire        pl_key0,
    inout  wire        pl_key1,
    inout  wire        tpad,
    inout  wire        beep,
    
    output wire        j4_1,
    output wire        j4_3,
    output wire        j4_5,
    output wire        j4_7,
    
    inout  wire        wdi
    );
  
    wire        p2f_clk0;
    reg [31:0]  clk_div;
    reg [31:0]  lcd_rst_cnt;
    reg         lcd_rstn_r = 0;

    assign cam_pwdn     = 0;
    assign cam_rst_n    = 1;
    assign lcd_pwm      = 1;
    assign lcd_rst      = lcd_rstn_r;


    //////////////////////////////////////////////
    // 看门狗
/*
    assign wdi = clk_div[17];
  
    always @(posedge pl_clk) begin
        clk_div <= clk_div + 1;
    end
*/
    //////////////////////////////////////////////
    // LCD复位

    always @(posedge p2f_clk0, negedge pl_reset) begin
        if (~pl_reset)
            lcd_rst_cnt <= 0;
        else
            lcd_rst_cnt <= lcd_rst_cnt + 1;
    end
  
    always @(posedge p2f_clk0, negedge pl_reset) begin
        if (~pl_reset)
            lcd_rstn_r <= 0;
        else if(lcd_rst_cnt >= 50_000)
            lcd_rstn_r <= 1;
    end
  
    wire        hdmi_pixel_clk;
    wire [23:0] vdma_tdata;
    wire        vdma_tvalid;
    wire        vdma_tlast;
    wire        vdma_tuser;
    wire        vdma_tready;

    //////////////////////////////////////////////
    // System
    design_0 design_0(
        .cam_pclk(cam_pclk),
        .cam_vsync(cam_vsync),
        .cam_href(cam_href),
        .cam_data(cam_data),
        .vid_data({lcd_r, lcd_g, lcd_b}),
        .vid_vsync(lcd_vs),
        .vid_hsync(lcd_hs),
        .vid_active_video(lcd_de),
        .vtg_pclk(lcd_clk),
        .p2f_clk0(p2f_clk0),
        .pll_clk1(cam_xclk),
        .I2C0_i2c0_scl_io(I2C0_i2c0_scl_io),
        .I2C0_i2c0_sda_io(I2C0_i2c0_sda_io),
        .I2C1_i2c1_scl_io(I2C1_i2c1_scl_io),
        .I2C1_i2c1_sda_io(I2C1_i2c1_sda_io), 
        .AXI_IIC_ds_i2c_sda_io(AXI_IIC_0_ds_i2c_sda_io),
        .AXI_IIC_ds_i2c_scl_io(AXI_IIC_0_ds_i2c_scl_io),
        .UART1_uart1_rx_in(UART1_uart1_rx_in),
        .UART1_uart1_tx_out(UART1_uart1_tx_out),
        .GPIO_pl_gpio_io({wdi, pl_led1, pl_led0, pl_key1, pl_key0, beep, tpad, t_cs, t_pen, gbc_key, gbc_led}),
        .hdmi_pixel_clk(hdmi_pixel_clk),
        .vdma_tdata(vdma_tdata),
        .vdma_tvalid(vdma_tvalid),
        .vdma_tlast(vdma_tlast),
        .vdma_tuser(vdma_tuser),
        .vdma_tready(vdma_tready)
    );

    //////////////////////////////////////////////
    // HDMI
    
    hdmi_top U_hdmi_top (
        .I_sys_clk     (pl_clk),
        .I_ext_rst     (~pl_reset),
        .I_hpd         (hdmi_hpd),
        .O_ddc_scl     (),
        .IO_ddc_sda    (),
        .O_tmds_ch0_p  (hdmi_d[0]),
        .O_tmds_ch1_p  (hdmi_d[1]),
        .O_tmds_ch2_p  (hdmi_d[2]),
        .O_tmds_clk_p  (hdmi_clk),
        .O_pixel_clk   (hdmi_pixel_clk),
        .I_vdma_tdata  (vdma_tdata),
        .I_vdma_tvalid (vdma_tvalid),
        .I_vdma_tlast  (vdma_tlast),
        .I_vdma_tuser  (vdma_tuser),
        .O_vdma_tready (vdma_tready)
    );

endmodule