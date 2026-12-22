/************************************************************\
**	Copyright (c) 2012-2025 anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Gen time	:	2026-01-19 15:46:11
**	DI version	:	174302 2025/09/09
**	TD version	:	6.2.1(build number:178840)
\************************************************************/

module design_0 (
    inout     wire              AXI_IIC_ds_i2c_sda_io ,
    inout     wire              AXI_IIC_ds_i2c_scl_io ,
    inout     wire       [11:0] GPIO_pl_gpio_io ,
    inout     wire              I2C0_i2c0_scl_io ,
    inout     wire              I2C0_i2c0_sda_io ,
    inout     wire              I2C1_i2c1_scl_io ,
    inout     wire              I2C1_i2c1_sda_io ,
    input     wire              UART1_uart1_rx_in ,
    input     wire              cam_pclk ,
    input     wire              cam_vsync ,
    input     wire              cam_href ,
    input     wire        [7:0] cam_data ,
    output    wire              vid_vsync ,
    output    wire              vid_hsync ,
    output    wire       [23:0] vid_data ,
    output    wire              vtg_pclk ,
    output    wire              p2f_clk0 ,
    output    wire              UART1_uart1_tx_out ,
    output    wire              pll_clk1 ,
    output    wire              vid_active_video ,
    input     wire              hdmi_pixel_clk ,
    output    wire       [23:0] vdma_tdata ,
    output    wire              vdma_tvalid ,
    output    wire              vdma_tlast ,
    output    wire              vdma_tuser ,
    input     wire              vdma_tready ,
    output    wire              vtg_sclk ,
    output    wire              vtg_locked ,
    output    wire       [95:0] vtg_timing ,
    output    wire       [7:0]  vtg_ctrl
); 
    wire              w_port__ARM_Processor_System_0__i2c0_scl_oe ;
    wire              w_net__ARM_Processor_System_0__i2c0_scl_oe ; 

    wire              w_port__ARM_Processor_System_0__i2c0_sda_oe ;
    wire              w_net__ARM_Processor_System_0__i2c0_sda_oe ; 

    wire              w_port__ARM_Processor_System_0__i2c1_scl_oe ;
    wire              w_net__ARM_Processor_System_0__i2c1_scl_oe ; 

    wire              w_port__ARM_Processor_System_0__i2c1_sda_oe ;
    wire              w_net__ARM_Processor_System_0__i2c1_sda_oe ; 

    wire [32:0]       w_port__ARM_Processor_System_0__master_gp0_axi_araddr ;
    wire [31:0]       w_port__AXI_Protocol_Converter_0__us_axi_araddr ;
    wire [32:0]       w_net__ARM_Processor_System_0__master_gp0_axi_araddr ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_arburst ;
    wire [1:0]        w_port__AXI_Protocol_Converter_0__us_axi_arburst ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp0_axi_arburst ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp0_axi_arcache ;
    wire [3:0]        w_port__AXI_Protocol_Converter_0__us_axi_arcache ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp0_axi_arcache ; 

    wire [11:0]       w_port__ARM_Processor_System_0__master_gp0_axi_arid ;
    wire [11:0]       w_port__AXI_Protocol_Converter_0__us_axi_arid ;
    wire [11:0]       w_net__ARM_Processor_System_0__master_gp0_axi_arid ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp0_axi_arlen ;
    wire [7:0]        w_port__AXI_Protocol_Converter_0__us_axi_arlen ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp0_axi_arlen ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_arlock ;
    wire [0:0]        w_port__AXI_Protocol_Converter_0__us_axi_arlock ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_arlock ; 

    wire [2:0]        w_port__ARM_Processor_System_0__master_gp0_axi_arprot ;
    wire [2:0]        w_port__AXI_Protocol_Converter_0__us_axi_arprot ;
    wire [2:0]        w_net__ARM_Processor_System_0__master_gp0_axi_arprot ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_arsize ;
    wire [2:0]        w_port__AXI_Protocol_Converter_0__us_axi_arsize ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp0_axi_arsize ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_arvalid ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_arvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_arvalid ; 

    wire [32:0]       w_port__ARM_Processor_System_0__master_gp0_axi_awaddr ;
    wire [31:0]       w_port__AXI_Protocol_Converter_0__us_axi_awaddr ;
    wire [32:0]       w_net__ARM_Processor_System_0__master_gp0_axi_awaddr ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_awburst ;
    wire [1:0]        w_port__AXI_Protocol_Converter_0__us_axi_awburst ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp0_axi_awburst ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp0_axi_awcache ;
    wire [3:0]        w_port__AXI_Protocol_Converter_0__us_axi_awcache ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp0_axi_awcache ; 

    wire [11:0]       w_port__ARM_Processor_System_0__master_gp0_axi_awid ;
    wire [11:0]       w_port__AXI_Protocol_Converter_0__us_axi_awid ;
    wire [11:0]       w_net__ARM_Processor_System_0__master_gp0_axi_awid ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp0_axi_awlen ;
    wire [7:0]        w_port__AXI_Protocol_Converter_0__us_axi_awlen ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp0_axi_awlen ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_awlock ;
    wire [0:0]        w_port__AXI_Protocol_Converter_0__us_axi_awlock ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_awlock ; 

    wire [2:0]        w_port__ARM_Processor_System_0__master_gp0_axi_awprot ;
    wire [2:0]        w_port__AXI_Protocol_Converter_0__us_axi_awprot ;
    wire [2:0]        w_net__ARM_Processor_System_0__master_gp0_axi_awprot ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_awsize ;
    wire [2:0]        w_port__AXI_Protocol_Converter_0__us_axi_awsize ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp0_axi_awsize ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_awvalid ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_awvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_awvalid ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_bready ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_bready ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_bready ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_rready ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_rready ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_rready ; 

    wire [31:0]       w_port__ARM_Processor_System_0__master_gp0_axi_wdata ;
    wire [31:0]       w_port__AXI_Protocol_Converter_0__us_axi_wdata ;
    wire [31:0]       w_net__ARM_Processor_System_0__master_gp0_axi_wdata ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_wlast ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_wlast ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_wlast ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp0_axi_wstrb ;
    wire [3:0]        w_port__AXI_Protocol_Converter_0__us_axi_wstrb ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp0_axi_wstrb ; 

    wire              w_port__ARM_Processor_System_0__master_gp0_axi_wvalid ;
    wire              w_port__AXI_Protocol_Converter_0__us_axi_wvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp0_axi_wvalid ; 

    wire [32:0]       w_port__ARM_Processor_System_0__master_gp1_axi_araddr ;
    wire [31:0]       w_port__AXI_Protocol_Converter_1__us_axi_araddr ;
    wire [32:0]       w_net__ARM_Processor_System_0__master_gp1_axi_araddr ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_arburst ;
    wire [1:0]        w_port__AXI_Protocol_Converter_1__us_axi_arburst ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp1_axi_arburst ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp1_axi_arcache ;
    wire [3:0]        w_port__AXI_Protocol_Converter_1__us_axi_arcache ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp1_axi_arcache ; 

    wire [11:0]       w_port__ARM_Processor_System_0__master_gp1_axi_arid ;
    wire [11:0]       w_port__AXI_Protocol_Converter_1__us_axi_arid ;
    wire [11:0]       w_net__ARM_Processor_System_0__master_gp1_axi_arid ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp1_axi_arlen ;
    wire [7:0]        w_port__AXI_Protocol_Converter_1__us_axi_arlen ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp1_axi_arlen ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_arlock ;
    wire [0:0]        w_port__AXI_Protocol_Converter_1__us_axi_arlock ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_arlock ; 

    wire [2:0]        w_port__ARM_Processor_System_0__master_gp1_axi_arprot ;
    wire [2:0]        w_port__AXI_Protocol_Converter_1__us_axi_arprot ;
    wire [2:0]        w_net__ARM_Processor_System_0__master_gp1_axi_arprot ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_arsize ;
    wire [2:0]        w_port__AXI_Protocol_Converter_1__us_axi_arsize ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp1_axi_arsize ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_arvalid ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_arvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_arvalid ; 

    wire [32:0]       w_port__ARM_Processor_System_0__master_gp1_axi_awaddr ;
    wire [31:0]       w_port__AXI_Protocol_Converter_1__us_axi_awaddr ;
    wire [32:0]       w_net__ARM_Processor_System_0__master_gp1_axi_awaddr ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_awburst ;
    wire [1:0]        w_port__AXI_Protocol_Converter_1__us_axi_awburst ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp1_axi_awburst ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp1_axi_awcache ;
    wire [3:0]        w_port__AXI_Protocol_Converter_1__us_axi_awcache ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp1_axi_awcache ; 

    wire [11:0]       w_port__ARM_Processor_System_0__master_gp1_axi_awid ;
    wire [11:0]       w_port__AXI_Protocol_Converter_1__us_axi_awid ;
    wire [11:0]       w_net__ARM_Processor_System_0__master_gp1_axi_awid ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp1_axi_awlen ;
    wire [7:0]        w_port__AXI_Protocol_Converter_1__us_axi_awlen ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp1_axi_awlen ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_awlock ;
    wire [0:0]        w_port__AXI_Protocol_Converter_1__us_axi_awlock ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_awlock ; 

    wire [2:0]        w_port__ARM_Processor_System_0__master_gp1_axi_awprot ;
    wire [2:0]        w_port__AXI_Protocol_Converter_1__us_axi_awprot ;
    wire [2:0]        w_net__ARM_Processor_System_0__master_gp1_axi_awprot ; 

    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_awsize ;
    wire [2:0]        w_port__AXI_Protocol_Converter_1__us_axi_awsize ;
    wire [1:0]        w_net__ARM_Processor_System_0__master_gp1_axi_awsize ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_awvalid ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_awvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_awvalid ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_bready ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_bready ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_bready ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_rready ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_rready ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_rready ; 

    wire [31:0]       w_port__ARM_Processor_System_0__master_gp1_axi_wdata ;
    wire [31:0]       w_port__AXI_Protocol_Converter_1__us_axi_wdata ;
    wire [31:0]       w_net__ARM_Processor_System_0__master_gp1_axi_wdata ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_wlast ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_wlast ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_wlast ; 

    wire [3:0]        w_port__ARM_Processor_System_0__master_gp1_axi_wstrb ;
    wire [3:0]        w_port__AXI_Protocol_Converter_1__us_axi_wstrb ;
    wire [3:0]        w_net__ARM_Processor_System_0__master_gp1_axi_wstrb ; 

    wire              w_port__ARM_Processor_System_0__master_gp1_axi_wvalid ;
    wire              w_port__AXI_Protocol_Converter_1__us_axi_wvalid ;
    wire              w_net__ARM_Processor_System_0__master_gp1_axi_wvalid ; 

    wire              w_port__ARM_Processor_System_0__p2f_clk0 ;
    wire              w_port__PLL_0__refclk ;
    wire              w_net__ARM_Processor_System_0__p2f_clk0 ; 

    wire              w_port__ARM_Processor_System_0__p2f_rst0_n ;
    wire              w_port__Processor_System_Reset_0__external_reset ;
    wire              w_net__ARM_Processor_System_0__p2f_rst0_n ; 

    wire [11:0]       w_port__ARM_Processor_System_0__pl_gpio_oe ;
    wire [11:0]       w_net__ARM_Processor_System_0__pl_gpio_oe ; 

    wire [11:0]       w_port__ARM_Processor_System_0__pl_gpio_out ;
    wire [11:0]       w_net__ARM_Processor_System_0__pl_gpio_out ; 

    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_arready ;
    wire              w_port__VDMA_0__m_axi_mm2s_arready ;
    wire              w_net__ARM_Processor_System_0__slave_hp0_axi_arready ; 

    wire [63:0]       w_port__ARM_Processor_System_0__slave_hp0_axi_rdata ;
    wire [63:0]       w_port__VDMA_0__m_axi_mm2s_rdata ;
    wire [63:0]       w_net__ARM_Processor_System_0__slave_hp0_axi_rdata ; 

    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_rlast ;
    wire              w_port__VDMA_0__m_axi_mm2s_rlast ;
    wire              w_net__ARM_Processor_System_0__slave_hp0_axi_rlast ; 

    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_rresp ;
    wire [1:0]        w_port__VDMA_0__m_axi_mm2s_rresp ;
    wire [1:0]        w_net__ARM_Processor_System_0__slave_hp0_axi_rresp ; 

    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_rvalid ;
    wire              w_port__VDMA_0__m_axi_mm2s_rvalid ;
    wire              w_net__ARM_Processor_System_0__slave_hp0_axi_rvalid ; 

    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_awready ;
    wire              w_port__VDMA_0__m_axi_s2mm_awready ;
    wire              w_net__ARM_Processor_System_0__slave_hp1_axi_awready ; 

    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_bresp ;
    wire [1:0]        w_port__VDMA_0__m_axi_s2mm_bresp ;
    wire [1:0]        w_net__ARM_Processor_System_0__slave_hp1_axi_bresp ; 

    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_bvalid ;
    wire              w_port__VDMA_0__m_axi_s2mm_bvalid ;
    wire              w_net__ARM_Processor_System_0__slave_hp1_axi_bvalid ; 

    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_wready ;
    wire              w_port__VDMA_0__m_axi_s2mm_wready ;
    wire              w_net__ARM_Processor_System_0__slave_hp1_axi_wready ; 

    wire              w_port__ARM_Processor_System_0__uart1_tx_out ;
    wire              w_net__ARM_Processor_System_0__uart1_tx_out ; 

    wire              w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tready ;
    wire              w_port__VDMA_0__m_axis_mm2s_tready ;
    wire              w_net__AXI4_Stream_to_Video_Out_0__s_axis_video_tready ; 

    wire [31:0]       w_port__AXI4_Stream_to_Video_Out_0__status ;
    wire [31:0]       w_port__AXI_GPIO_0__gpio_io_i ;
    wire [31:0]       w_net__AXI4_Stream_to_Video_Out_0__status ; 

    wire              w_port__AXI4_Stream_to_Video_Out_0__vid_active_video ;
    wire              w_net__AXI4_Stream_to_Video_Out_0__vid_active_video ; 

    wire [23:0]       w_port__AXI4_Stream_to_Video_Out_0__vid_data ;
    wire [23:0]       w_net__AXI4_Stream_to_Video_Out_0__vid_data ; 

    wire              w_port__AXI4_Stream_to_Video_Out_0__vid_hsync ;
    wire              w_net__AXI4_Stream_to_Video_Out_0__vid_hsync ; 

    wire              w_port__AXI4_Stream_to_Video_Out_0__vid_vsync ;
    wire              w_net__AXI4_Stream_to_Video_Out_0__vid_vsync ; 

    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_ce ;
    wire              w_port__video_timing_generator_v01_1__vtg_ce ;
    wire              w_net__AXI4_Stream_to_Video_Out_0__vtg_ce ; 

    wire              w_port__AXI_GPIO_0__s_axi_arready ;
    wire              w_port__AXI_Matrix_0__ds0_arready ;
    wire              w_net__AXI_GPIO_0__s_axi_arready ; 

    wire              w_port__AXI_GPIO_0__s_axi_awready ;
    wire              w_port__AXI_Matrix_0__ds0_awready ;
    wire              w_net__AXI_GPIO_0__s_axi_awready ; 

    wire [1:0]        w_port__AXI_GPIO_0__s_axi_bresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds0_bresp ;
    wire [1:0]        w_net__AXI_GPIO_0__s_axi_bresp ; 

    wire              w_port__AXI_GPIO_0__s_axi_bvalid ;
    wire              w_port__AXI_Matrix_0__ds0_bvalid ;
    wire              w_net__AXI_GPIO_0__s_axi_bvalid ; 

    wire [31:0]       w_port__AXI_GPIO_0__s_axi_rdata ;
    wire [31:0]       w_port__AXI_Matrix_0__ds0_rdata ;
    wire [31:0]       w_net__AXI_GPIO_0__s_axi_rdata ; 

    wire [1:0]        w_port__AXI_GPIO_0__s_axi_rresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds0_rresp ;
    wire [1:0]        w_net__AXI_GPIO_0__s_axi_rresp ; 

    wire              w_port__AXI_GPIO_0__s_axi_rvalid ;
    wire              w_port__AXI_Matrix_0__ds0_rvalid ;
    wire              w_net__AXI_GPIO_0__s_axi_rvalid ; 

    wire              w_port__AXI_GPIO_0__s_axi_wready ;
    wire              w_port__AXI_Matrix_0__ds0_wready ;
    wire              w_net__AXI_GPIO_0__s_axi_wready ; 

    wire              w_port__AXI_IIC_0__ds_i2c_scl_o ;
    wire              w_net__AXI_IIC_0__ds_i2c_scl_o ; 

    wire              w_port__AXI_IIC_0__ds_i2c_scl_t ;
    wire              w_net__AXI_IIC_0__ds_i2c_scl_t ; 

    wire              w_port__AXI_IIC_0__ds_i2c_sda_o ;
    wire              w_net__AXI_IIC_0__ds_i2c_sda_o ; 

    wire              w_port__AXI_IIC_0__ds_i2c_sda_t ;
    wire              w_net__AXI_IIC_0__ds_i2c_sda_t ; 

    wire              w_port__AXI_IIC_0__us_axi_arready ;
    wire              w_port__AXI_Protocol_Converter_1__ds_axi_arready ;
    wire              w_net__AXI_IIC_0__us_axi_arready ; 

    wire              w_port__AXI_IIC_0__us_axi_awready ;
    wire              w_port__AXI_Protocol_Converter_1__ds_axi_awready ;
    wire              w_net__AXI_IIC_0__us_axi_awready ; 

    wire [1:0]        w_port__AXI_IIC_0__us_axi_bresp ;
    wire [1:0]        w_port__AXI_Protocol_Converter_1__ds_axi_bresp ;
    wire [1:0]        w_net__AXI_IIC_0__us_axi_bresp ; 

    wire              w_port__AXI_IIC_0__us_axi_bvalid ;
    wire              w_port__AXI_Protocol_Converter_1__ds_axi_bvalid ;
    wire              w_net__AXI_IIC_0__us_axi_bvalid ; 

    wire [31:0]       w_port__AXI_IIC_0__us_axi_rdata ;
    wire [31:0]       w_port__AXI_Protocol_Converter_1__ds_axi_rdata ;
    wire [31:0]       w_net__AXI_IIC_0__us_axi_rdata ; 

    wire [1:0]        w_port__AXI_IIC_0__us_axi_rresp ;
    wire [1:0]        w_port__AXI_Protocol_Converter_1__ds_axi_rresp ;
    wire [1:0]        w_net__AXI_IIC_0__us_axi_rresp ; 

    wire              w_port__AXI_IIC_0__us_axi_rvalid ;
    wire              w_port__AXI_Protocol_Converter_1__ds_axi_rvalid ;
    wire              w_net__AXI_IIC_0__us_axi_rvalid ; 

    wire              w_port__AXI_IIC_0__us_axi_wready ;
    wire              w_port__AXI_Protocol_Converter_1__ds_axi_wready ;
    wire              w_net__AXI_IIC_0__us_axi_wready ; 

    wire              w_port__AXI_IIC_0__ds_i2c_scl_i ;
    wire              w_net__AXI_IIC_ds_i2c_scl_i ; 

    wire              w_port__AXI_IIC_0__ds_i2c_sda_i ;
    wire              w_net__AXI_IIC_ds_i2c_sda_i ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds0_araddr ;
    wire [8:0]        w_port__AXI_GPIO_0__s_axi_araddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds0_araddr ; 

    wire              w_port__AXI_Matrix_0__ds0_arvalid ;
    wire              w_port__AXI_GPIO_0__s_axi_arvalid ;
    wire              w_net__AXI_Matrix_0__ds0_arvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds0_awaddr ;
    wire [8:0]        w_port__AXI_GPIO_0__s_axi_awaddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds0_awaddr ; 

    wire              w_port__AXI_Matrix_0__ds0_awvalid ;
    wire              w_port__AXI_GPIO_0__s_axi_awvalid ;
    wire              w_net__AXI_Matrix_0__ds0_awvalid ; 

    wire              w_port__AXI_Matrix_0__ds0_bready ;
    wire              w_port__AXI_GPIO_0__s_axi_bready ;
    wire              w_net__AXI_Matrix_0__ds0_bready ; 

    wire              w_port__AXI_Matrix_0__ds0_rready ;
    wire              w_port__AXI_GPIO_0__s_axi_rready ;
    wire              w_net__AXI_Matrix_0__ds0_rready ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds0_wdata ;
    wire [31:0]       w_port__AXI_GPIO_0__s_axi_wdata ;
    wire [31:0]       w_net__AXI_Matrix_0__ds0_wdata ; 

    wire [3:0]        w_port__AXI_Matrix_0__ds0_wstrb ;
    wire [3:0]        w_port__AXI_GPIO_0__s_axi_wstrb ;
    wire [3:0]        w_net__AXI_Matrix_0__ds0_wstrb ; 

    wire              w_port__AXI_Matrix_0__ds0_wvalid ;
    wire              w_port__AXI_GPIO_0__s_axi_wvalid ;
    wire              w_net__AXI_Matrix_0__ds0_wvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds1_araddr ;
    wire [12:0]       w_port__video_timing_generator_v01_1__s_axi_araddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds1_araddr ; 

    wire              w_port__AXI_Matrix_0__ds1_arvalid ;
    wire              w_port__video_timing_generator_v01_1__s_axi_arvalid ;
    wire              w_net__AXI_Matrix_0__ds1_arvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds1_awaddr ;
    wire [12:0]       w_port__video_timing_generator_v01_1__s_axi_awaddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds1_awaddr ; 

    wire              w_port__AXI_Matrix_0__ds1_awvalid ;
    wire              w_port__video_timing_generator_v01_1__s_axi_awvalid ;
    wire              w_net__AXI_Matrix_0__ds1_awvalid ; 

    wire              w_port__AXI_Matrix_0__ds1_bready ;
    wire              w_port__video_timing_generator_v01_1__s_axi_bready ;
    wire              w_net__AXI_Matrix_0__ds1_bready ; 

    wire              w_port__AXI_Matrix_0__ds1_rready ;
    wire              w_port__video_timing_generator_v01_1__s_axi_rready ;
    wire              w_net__AXI_Matrix_0__ds1_rready ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds1_wdata ;
    wire [31:0]       w_port__video_timing_generator_v01_1__s_axi_wdata ;
    wire [31:0]       w_net__AXI_Matrix_0__ds1_wdata ; 

    wire [3:0]        w_port__AXI_Matrix_0__ds1_wstrb ;
    wire [3:0]        w_port__video_timing_generator_v01_1__s_axi_wstrb ;
    wire [3:0]        w_net__AXI_Matrix_0__ds1_wstrb ; 

    wire              w_port__AXI_Matrix_0__ds1_wvalid ;
    wire              w_port__video_timing_generator_v01_1__s_axi_wvalid ;
    wire              w_net__AXI_Matrix_0__ds1_wvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds2_araddr ;
    wire [8:0]        w_port__VDMA_0__axi_lite_araddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds2_araddr ; 

    wire              w_port__AXI_Matrix_0__ds2_arvalid ;
    wire              w_port__VDMA_0__axi_lite_arvalid ;
    wire              w_net__AXI_Matrix_0__ds2_arvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds2_awaddr ;
    wire [8:0]        w_port__VDMA_0__axi_lite_awaddr ;
    wire [31:0]       w_net__AXI_Matrix_0__ds2_awaddr ; 

    wire              w_port__AXI_Matrix_0__ds2_awvalid ;
    wire              w_port__VDMA_0__axi_lite_awvalid ;
    wire              w_net__AXI_Matrix_0__ds2_awvalid ; 

    wire              w_port__AXI_Matrix_0__ds2_bready ;
    wire              w_port__VDMA_0__axi_lite_bready ;
    wire              w_net__AXI_Matrix_0__ds2_bready ; 

    wire              w_port__AXI_Matrix_0__ds2_rready ;
    wire              w_port__VDMA_0__axi_lite_rready ;
    wire              w_net__AXI_Matrix_0__ds2_rready ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds2_wdata ;
    wire [31:0]       w_port__VDMA_0__axi_lite_wdata ;
    wire [31:0]       w_net__AXI_Matrix_0__ds2_wdata ; 

    wire              w_port__AXI_Matrix_0__ds2_wvalid ;
    wire              w_port__VDMA_0__axi_lite_wvalid ;
    wire              w_net__AXI_Matrix_0__ds2_wvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds3_araddr ;
    wire [4:0]        w_port__axi_addr_cfg_0__S_AXI_ARADDR ;
    wire [31:0]       w_net__AXI_Matrix_0__ds3_araddr ; 

    wire [2:0]        w_port__AXI_Matrix_0__ds3_arprot ;
    wire [2:0]        w_port__axi_addr_cfg_0__S_AXI_ARPROT ;
    wire [2:0]        w_net__AXI_Matrix_0__ds3_arprot ; 

    wire              w_port__AXI_Matrix_0__ds3_arvalid ;
    wire              w_port__axi_addr_cfg_0__S_AXI_ARVALID ;
    wire              w_net__AXI_Matrix_0__ds3_arvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds3_awaddr ;
    wire [4:0]        w_port__axi_addr_cfg_0__S_AXI_AWADDR ;
    wire [31:0]       w_net__AXI_Matrix_0__ds3_awaddr ; 

    wire [2:0]        w_port__AXI_Matrix_0__ds3_awprot ;
    wire [2:0]        w_port__axi_addr_cfg_0__S_AXI_AWPROT ;
    wire [2:0]        w_net__AXI_Matrix_0__ds3_awprot ; 

    wire              w_port__AXI_Matrix_0__ds3_awvalid ;
    wire              w_port__axi_addr_cfg_0__S_AXI_AWVALID ;
    wire              w_net__AXI_Matrix_0__ds3_awvalid ; 

    wire              w_port__AXI_Matrix_0__ds3_bready ;
    wire              w_port__axi_addr_cfg_0__S_AXI_BREADY ;
    wire              w_net__AXI_Matrix_0__ds3_bready ; 

    wire              w_port__AXI_Matrix_0__ds3_rready ;
    wire              w_port__axi_addr_cfg_0__S_AXI_RREADY ;
    wire              w_net__AXI_Matrix_0__ds3_rready ; 

    wire [31:0]       w_port__AXI_Matrix_0__ds3_wdata ;
    wire [31:0]       w_port__axi_addr_cfg_0__S_AXI_WDATA ;
    wire [31:0]       w_net__AXI_Matrix_0__ds3_wdata ; 

    wire [3:0]        w_port__AXI_Matrix_0__ds3_wstrb ;
    wire [3:0]        w_port__axi_addr_cfg_0__S_AXI_WSTRB ;
    wire [3:0]        w_net__AXI_Matrix_0__ds3_wstrb ; 

    wire              w_port__AXI_Matrix_0__ds3_wvalid ;
    wire              w_port__axi_addr_cfg_0__S_AXI_WVALID ;
    wire              w_net__AXI_Matrix_0__ds3_wvalid ; 

    wire              w_port__AXI_Matrix_0__us0_arready ;
    wire              w_port__AXI_Protocol_Converter_0__ds_axi_arready ;
    wire              w_net__AXI_Matrix_0__us0_arready ; 

    wire              w_port__AXI_Matrix_0__us0_awready ;
    wire              w_port__AXI_Protocol_Converter_0__ds_axi_awready ;
    wire              w_net__AXI_Matrix_0__us0_awready ; 

    wire [1:0]        w_port__AXI_Matrix_0__us0_bresp ;
    wire [1:0]        w_port__AXI_Protocol_Converter_0__ds_axi_bresp ;
    wire [1:0]        w_net__AXI_Matrix_0__us0_bresp ; 

    wire              w_port__AXI_Matrix_0__us0_bvalid ;
    wire              w_port__AXI_Protocol_Converter_0__ds_axi_bvalid ;
    wire              w_net__AXI_Matrix_0__us0_bvalid ; 

    wire [31:0]       w_port__AXI_Matrix_0__us0_rdata ;
    wire [31:0]       w_port__AXI_Protocol_Converter_0__ds_axi_rdata ;
    wire [31:0]       w_net__AXI_Matrix_0__us0_rdata ; 

    wire [1:0]        w_port__AXI_Matrix_0__us0_rresp ;
    wire [1:0]        w_port__AXI_Protocol_Converter_0__ds_axi_rresp ;
    wire [1:0]        w_net__AXI_Matrix_0__us0_rresp ; 

    wire              w_port__AXI_Matrix_0__us0_rvalid ;
    wire              w_port__AXI_Protocol_Converter_0__ds_axi_rvalid ;
    wire              w_net__AXI_Matrix_0__us0_rvalid ; 

    wire              w_port__AXI_Matrix_0__us0_wready ;
    wire              w_port__AXI_Protocol_Converter_0__ds_axi_wready ;
    wire              w_net__AXI_Matrix_0__us0_wready ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_0__ds_axi_araddr ;
    wire [31:0]       w_port__AXI_Matrix_0__us0_araddr ;
    wire [31:0]       w_net__AXI_Protocol_Converter_0__ds_axi_araddr ; 

    wire [2:0]        w_port__AXI_Protocol_Converter_0__ds_axi_arprot ;
    wire [2:0]        w_port__AXI_Matrix_0__us0_arprot ;
    wire [2:0]        w_net__AXI_Protocol_Converter_0__ds_axi_arprot ; 

    wire              w_port__AXI_Protocol_Converter_0__ds_axi_arvalid ;
    wire              w_port__AXI_Matrix_0__us0_arvalid ;
    wire              w_net__AXI_Protocol_Converter_0__ds_axi_arvalid ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_0__ds_axi_awaddr ;
    wire [31:0]       w_port__AXI_Matrix_0__us0_awaddr ;
    wire [31:0]       w_net__AXI_Protocol_Converter_0__ds_axi_awaddr ; 

    wire [2:0]        w_port__AXI_Protocol_Converter_0__ds_axi_awprot ;
    wire [2:0]        w_port__AXI_Matrix_0__us0_awprot ;
    wire [2:0]        w_net__AXI_Protocol_Converter_0__ds_axi_awprot ; 

    wire              w_port__AXI_Protocol_Converter_0__ds_axi_awvalid ;
    wire              w_port__AXI_Matrix_0__us0_awvalid ;
    wire              w_net__AXI_Protocol_Converter_0__ds_axi_awvalid ; 

    wire              w_port__AXI_Protocol_Converter_0__ds_axi_bready ;
    wire              w_port__AXI_Matrix_0__us0_bready ;
    wire              w_net__AXI_Protocol_Converter_0__ds_axi_bready ; 

    wire              w_port__AXI_Protocol_Converter_0__ds_axi_rready ;
    wire              w_port__AXI_Matrix_0__us0_rready ;
    wire              w_net__AXI_Protocol_Converter_0__ds_axi_rready ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_0__ds_axi_wdata ;
    wire [31:0]       w_port__AXI_Matrix_0__us0_wdata ;
    wire [31:0]       w_net__AXI_Protocol_Converter_0__ds_axi_wdata ; 

    wire [3:0]        w_port__AXI_Protocol_Converter_0__ds_axi_wstrb ;
    wire [3:0]        w_port__AXI_Matrix_0__us0_wstrb ;
    wire [3:0]        w_net__AXI_Protocol_Converter_0__ds_axi_wstrb ; 

    wire              w_port__AXI_Protocol_Converter_0__ds_axi_wvalid ;
    wire              w_port__AXI_Matrix_0__us0_wvalid ;
    wire              w_net__AXI_Protocol_Converter_0__ds_axi_wvalid ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_arready ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_arready ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_arready ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_awready ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_awready ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_awready ; 

    wire [11:0]       w_port__AXI_Protocol_Converter_0__us_axi_bid ;
    wire [11:0]       w_port__ARM_Processor_System_0__master_gp0_axi_bid ;
    wire [11:0]       w_net__AXI_Protocol_Converter_0__us_axi_bid ; 

    wire [1:0]        w_port__AXI_Protocol_Converter_0__us_axi_bresp ;
    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_bresp ;
    wire [1:0]        w_net__AXI_Protocol_Converter_0__us_axi_bresp ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_bvalid ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_bvalid ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_bvalid ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_0__us_axi_rdata ;
    wire [31:0]       w_port__ARM_Processor_System_0__master_gp0_axi_rdata ;
    wire [31:0]       w_net__AXI_Protocol_Converter_0__us_axi_rdata ; 

    wire [11:0]       w_port__AXI_Protocol_Converter_0__us_axi_rid ;
    wire [11:0]       w_port__ARM_Processor_System_0__master_gp0_axi_rid ;
    wire [11:0]       w_net__AXI_Protocol_Converter_0__us_axi_rid ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_rlast ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_rlast ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_rlast ; 

    wire [1:0]        w_port__AXI_Protocol_Converter_0__us_axi_rresp ;
    wire [1:0]        w_port__ARM_Processor_System_0__master_gp0_axi_rresp ;
    wire [1:0]        w_net__AXI_Protocol_Converter_0__us_axi_rresp ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_rvalid ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_rvalid ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_rvalid ; 

    wire              w_port__AXI_Protocol_Converter_0__us_axi_wready ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_wready ;
    wire              w_net__AXI_Protocol_Converter_0__us_axi_wready ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_1__ds_axi_araddr ;
    wire [7:0]        w_port__AXI_IIC_0__us_axi_araddr ;
    wire [31:0]       w_net__AXI_Protocol_Converter_1__ds_axi_araddr ; 

    wire              w_port__AXI_Protocol_Converter_1__ds_axi_arvalid ;
    wire              w_port__AXI_IIC_0__us_axi_arvalid ;
    wire              w_net__AXI_Protocol_Converter_1__ds_axi_arvalid ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_1__ds_axi_awaddr ;
    wire [7:0]        w_port__AXI_IIC_0__us_axi_awaddr ;
    wire [31:0]       w_net__AXI_Protocol_Converter_1__ds_axi_awaddr ; 

    wire              w_port__AXI_Protocol_Converter_1__ds_axi_awvalid ;
    wire              w_port__AXI_IIC_0__us_axi_awvalid ;
    wire              w_net__AXI_Protocol_Converter_1__ds_axi_awvalid ; 

    wire              w_port__AXI_Protocol_Converter_1__ds_axi_bready ;
    wire              w_port__AXI_IIC_0__us_axi_bready ;
    wire              w_net__AXI_Protocol_Converter_1__ds_axi_bready ; 

    wire              w_port__AXI_Protocol_Converter_1__ds_axi_rready ;
    wire              w_port__AXI_IIC_0__us_axi_rready ;
    wire              w_net__AXI_Protocol_Converter_1__ds_axi_rready ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_1__ds_axi_wdata ;
    wire [31:0]       w_port__AXI_IIC_0__us_axi_wdata ;
    wire [31:0]       w_net__AXI_Protocol_Converter_1__ds_axi_wdata ; 

    wire              w_port__AXI_Protocol_Converter_1__ds_axi_wvalid ;
    wire              w_port__AXI_IIC_0__us_axi_wvalid ;
    wire              w_net__AXI_Protocol_Converter_1__ds_axi_wvalid ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_arready ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_arready ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_arready ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_awready ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_awready ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_awready ; 

    wire [11:0]       w_port__AXI_Protocol_Converter_1__us_axi_bid ;
    wire [11:0]       w_port__ARM_Processor_System_0__master_gp1_axi_bid ;
    wire [11:0]       w_net__AXI_Protocol_Converter_1__us_axi_bid ; 

    wire [1:0]        w_port__AXI_Protocol_Converter_1__us_axi_bresp ;
    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_bresp ;
    wire [1:0]        w_net__AXI_Protocol_Converter_1__us_axi_bresp ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_bvalid ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_bvalid ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_bvalid ; 

    wire [31:0]       w_port__AXI_Protocol_Converter_1__us_axi_rdata ;
    wire [31:0]       w_port__ARM_Processor_System_0__master_gp1_axi_rdata ;
    wire [31:0]       w_net__AXI_Protocol_Converter_1__us_axi_rdata ; 

    wire [11:0]       w_port__AXI_Protocol_Converter_1__us_axi_rid ;
    wire [11:0]       w_port__ARM_Processor_System_0__master_gp1_axi_rid ;
    wire [11:0]       w_net__AXI_Protocol_Converter_1__us_axi_rid ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_rlast ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_rlast ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_rlast ; 

    wire [1:0]        w_port__AXI_Protocol_Converter_1__us_axi_rresp ;
    wire [1:0]        w_port__ARM_Processor_System_0__master_gp1_axi_rresp ;
    wire [1:0]        w_net__AXI_Protocol_Converter_1__us_axi_rresp ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_rvalid ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_rvalid ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_rvalid ; 

    wire              w_port__AXI_Protocol_Converter_1__us_axi_wready ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_wready ;
    wire              w_net__AXI_Protocol_Converter_1__us_axi_wready ; 

    wire [15:0]       w_port__Concat_0__Dout ;
    wire [15:0]       w_port__ARM_Processor_System_0__f2p_irq ;
    wire [15:0]       w_net__Concat_0__Dout ; 

    wire [11:0]       w_port__ARM_Processor_System_0__pl_gpio_in ;
    wire [11:0]       w_net__GPIO_pl_gpio_in ; 

    wire              w_port__ARM_Processor_System_0__i2c0_scl_in ;
    wire              w_net__I2C0_i2c0_scl_in ; 

    wire              w_port__ARM_Processor_System_0__i2c0_sda_in ;
    wire              w_net__I2C0_i2c0_sda_in ; 

    wire              w_port__ARM_Processor_System_0__i2c1_scl_in ;
    wire              w_net__I2C1_i2c1_scl_in ; 

    wire              w_port__ARM_Processor_System_0__i2c1_sda_in ;
    wire              w_net__I2C1_i2c1_sda_in ; 

    wire              w_port__PLL_0__clk0_out ;
    wire              w_port__ARM_Processor_System_0__master_gp0_axi_aclk ;
    wire              w_port__AXI_Matrix_0__aclk ;
    wire              w_port__VDMA_0__s_axi_lite_aclk ;
    wire              w_port__video_timing_generator_v01_1__aclk ;
    wire              w_port__AXI_Protocol_Converter_0__aclk ;
    wire              w_port__AXI_GPIO_0__s_axi_aclk ;
    wire              w_port__axi_addr_cfg_0__S_AXI_ACLK ;
    wire              w_port__dvp_to_axis_0__aclk ;
    wire              w_port__VDMA_0__s_axis_s2mm_aclk ;
    wire              w_net__PLL_0__clk0_out ; 

    wire              w_port__PLL_0__clk1_out ;
    wire              w_net__PLL_0__clk1_out ; 

    wire              w_port__PLL_0__clk2_out ;
    wire              w_port__VDMA_0__m_axis_mm2s_aclk ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__aclk ;
    wire              w_port__VDMA_0__m_axi_mm2s_aclk ;
    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_aclk ;
    wire              w_port__VDMA_0__m_axi_s2mm_aclk ;
    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_aclk ;
    wire              w_net__PLL_0__clk2_out ; 

    wire              w_port__PLL_0__clk3_out ;
    wire              w_port__AXI_IIC_0__aclk ;
    wire              w_port__ARM_Processor_System_0__master_gp1_axi_aclk ;
    wire              w_port__AXI_Protocol_Converter_1__aclk ;
    wire              w_net__PLL_0__clk3_out ; 

    wire              w_port__PLL_0__clk4_out ;
    wire              w_port__Processor_System_Reset_0__clk ;
    wire              w_net__PLL_0__clk4_out ; 

    wire              w_port__PLL_0__lock ;
    wire              w_port__Processor_System_Reset_0__pll_locked ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__aclken ;
    wire              w_net__PLL_0__lock ; 

    wire [0:0]        w_port__Processor_System_Reset_0__peripheral_aresetn ;
    wire              w_port__AXI_Matrix_0__aresetn ;
    wire              w_port__VDMA_0__resetn ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__aresetn ;
    wire              w_port__video_timing_generator_v01_1__arst_n ;
    wire              w_port__AXI_Protocol_Converter_0__aresetn ;
    wire              w_port__AXI_GPIO_0__s_axi_aresetn ;
    wire              w_port__axi_addr_cfg_0__S_AXI_ARESETN ;
    wire              w_port__AXI_Protocol_Converter_1__aresetn ;
    wire              w_port__AXI_IIC_0__aresetn ;
    wire              w_port__dvp_to_axis_0__rst_n ;
    wire [0:0]        w_net__Processor_System_Reset_0__peripheral_aresetn ; 

    wire              w_port__ARM_Processor_System_0__uart1_rx_in ;
    wire              w_net__UART1_uart1_rx_in ; 

    wire              w_port__VDMA_0__axi_lite_arready ;
    wire              w_port__AXI_Matrix_0__ds2_arready ;
    wire              w_net__VDMA_0__axi_lite_arready ; 

    wire              w_port__VDMA_0__axi_lite_awready ;
    wire              w_port__AXI_Matrix_0__ds2_awready ;
    wire              w_net__VDMA_0__axi_lite_awready ; 

    wire [1:0]        w_port__VDMA_0__axi_lite_bresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds2_bresp ;
    wire [1:0]        w_net__VDMA_0__axi_lite_bresp ; 

    wire              w_port__VDMA_0__axi_lite_bvalid ;
    wire              w_port__AXI_Matrix_0__ds2_bvalid ;
    wire              w_net__VDMA_0__axi_lite_bvalid ; 

    wire [31:0]       w_port__VDMA_0__axi_lite_rdata ;
    wire [31:0]       w_port__AXI_Matrix_0__ds2_rdata ;
    wire [31:0]       w_net__VDMA_0__axi_lite_rdata ; 

    wire [1:0]        w_port__VDMA_0__axi_lite_rresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds2_rresp ;
    wire [1:0]        w_net__VDMA_0__axi_lite_rresp ; 

    wire              w_port__VDMA_0__axi_lite_rvalid ;
    wire              w_port__AXI_Matrix_0__ds2_rvalid ;
    wire              w_net__VDMA_0__axi_lite_rvalid ; 

    wire              w_port__VDMA_0__axi_lite_wready ;
    wire              w_port__AXI_Matrix_0__ds2_wready ;
    wire              w_net__VDMA_0__axi_lite_wready ; 

    wire [31:0]       w_port__VDMA_0__m_axi_mm2s_araddr ;
    wire [32:0]       w_port__ARM_Processor_System_0__slave_hp0_axi_araddr ;
    wire [31:0]       w_net__VDMA_0__m_axi_mm2s_araddr ; 

    wire [1:0]        w_port__VDMA_0__m_axi_mm2s_arburst ;
    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_arburst ;
    wire [1:0]        w_net__VDMA_0__m_axi_mm2s_arburst ; 

    wire [3:0]        w_port__VDMA_0__m_axi_mm2s_arcache ;
    wire [3:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_arcache ;
    wire [3:0]        w_net__VDMA_0__m_axi_mm2s_arcache ; 

    wire [7:0]        w_port__VDMA_0__m_axi_mm2s_arlen ;
    wire [3:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_arlen ;
    wire [7:0]        w_net__VDMA_0__m_axi_mm2s_arlen ; 

    wire [2:0]        w_port__VDMA_0__m_axi_mm2s_arprot ;
    wire [2:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_arprot ;
    wire [2:0]        w_net__VDMA_0__m_axi_mm2s_arprot ; 

    wire [2:0]        w_port__VDMA_0__m_axi_mm2s_arsize ;
    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp0_axi_arsize ;
    wire [2:0]        w_net__VDMA_0__m_axi_mm2s_arsize ; 

    wire              w_port__VDMA_0__m_axi_mm2s_arvalid ;
    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_arvalid ;
    wire              w_net__VDMA_0__m_axi_mm2s_arvalid ; 

    wire              w_port__VDMA_0__m_axi_mm2s_rready ;
    wire              w_port__ARM_Processor_System_0__slave_hp0_axi_rready ;
    wire              w_net__VDMA_0__m_axi_mm2s_rready ; 

    wire [31:0]       w_port__VDMA_0__m_axi_s2mm_awaddr ;
    wire [32:0]       w_port__ARM_Processor_System_0__slave_hp1_axi_awaddr ;
    wire [31:0]       w_net__VDMA_0__m_axi_s2mm_awaddr ; 

    wire [1:0]        w_port__VDMA_0__m_axi_s2mm_awburst ;
    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_awburst ;
    wire [1:0]        w_net__VDMA_0__m_axi_s2mm_awburst ; 

    wire [3:0]        w_port__VDMA_0__m_axi_s2mm_awcache ;
    wire [3:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_awcache ;
    wire [3:0]        w_net__VDMA_0__m_axi_s2mm_awcache ; 

    wire [7:0]        w_port__VDMA_0__m_axi_s2mm_awlen ;
    wire [3:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_awlen ;
    wire [7:0]        w_net__VDMA_0__m_axi_s2mm_awlen ; 

    wire [2:0]        w_port__VDMA_0__m_axi_s2mm_awprot ;
    wire [2:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_awprot ;
    wire [2:0]        w_net__VDMA_0__m_axi_s2mm_awprot ; 

    wire [2:0]        w_port__VDMA_0__m_axi_s2mm_awsize ;
    wire [1:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_awsize ;
    wire [2:0]        w_net__VDMA_0__m_axi_s2mm_awsize ; 

    wire              w_port__VDMA_0__m_axi_s2mm_awvalid ;
    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_awvalid ;
    wire              w_net__VDMA_0__m_axi_s2mm_awvalid ; 

    wire              w_port__VDMA_0__m_axi_s2mm_bready ;
    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_bready ;
    wire              w_net__VDMA_0__m_axi_s2mm_bready ; 

    wire [63:0]       w_port__VDMA_0__m_axi_s2mm_wdata ;
    wire [63:0]       w_port__ARM_Processor_System_0__slave_hp1_axi_wdata ;
    wire [63:0]       w_net__VDMA_0__m_axi_s2mm_wdata ; 

    wire              w_port__VDMA_0__m_axi_s2mm_wlast ;
    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_wlast ;
    wire              w_net__VDMA_0__m_axi_s2mm_wlast ; 

    wire [7:0]        w_port__VDMA_0__m_axi_s2mm_wstrb ;
    wire [7:0]        w_port__ARM_Processor_System_0__slave_hp1_axi_wstrb ;
    wire [7:0]        w_net__VDMA_0__m_axi_s2mm_wstrb ; 

    wire              w_port__VDMA_0__m_axi_s2mm_wvalid ;
    wire              w_port__ARM_Processor_System_0__slave_hp1_axi_wvalid ;
    wire              w_net__VDMA_0__m_axi_s2mm_wvalid ; 

    wire [23:0]       w_port__VDMA_0__m_axis_mm2s_tdata ;
    wire [23:0]       w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tdata ;
    wire [23:0]       w_net__VDMA_0__m_axis_mm2s_tdata ; 

    wire              w_port__VDMA_0__m_axis_mm2s_tlast ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tlast ;
    wire              w_net__VDMA_0__m_axis_mm2s_tlast ; 

    wire [0:0]        w_port__VDMA_0__m_axis_mm2s_tuser ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tuser ;
    wire [0:0]        w_net__VDMA_0__m_axis_mm2s_tuser ; 

    wire              w_port__VDMA_0__m_axis_mm2s_tvalid ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tvalid ;
    wire              w_net__VDMA_0__m_axis_mm2s_tvalid ; 

    wire              w_port__VDMA_0__mm2s_introut ;
    wire [0:0]        w_port__Concat_0__In0 ;
    wire              w_net__VDMA_0__mm2s_introut ; 

    wire              w_port__VDMA_0__s2mm_introut ;
    wire [0:0]        w_port__Concat_0__In1 ;
    wire              w_net__VDMA_0__s2mm_introut ; 

    wire              w_port__VDMA_0__s_axis_s2mm_tready ;
    wire              w_port__dvp_to_axis_0__m_axis_tready ;
    wire              w_net__VDMA_0__s_axis_s2mm_tready ; 

    wire              w_port__axi_addr_cfg_0__S_AXI_ARREADY ;
    wire              w_port__AXI_Matrix_0__ds3_arready ;
    wire              w_net__axi_addr_cfg_0__S_AXI_ARREADY ; 

    wire              w_port__axi_addr_cfg_0__S_AXI_AWREADY ;
    wire              w_port__AXI_Matrix_0__ds3_awready ;
    wire              w_net__axi_addr_cfg_0__S_AXI_AWREADY ; 

    wire [1:0]        w_port__axi_addr_cfg_0__S_AXI_BRESP ;
    wire [1:0]        w_port__AXI_Matrix_0__ds3_bresp ;
    wire [1:0]        w_net__axi_addr_cfg_0__S_AXI_BRESP ; 

    wire              w_port__axi_addr_cfg_0__S_AXI_BVALID ;
    wire              w_port__AXI_Matrix_0__ds3_bvalid ;
    wire              w_net__axi_addr_cfg_0__S_AXI_BVALID ; 

    wire [31:0]       w_port__axi_addr_cfg_0__S_AXI_RDATA ;
    wire [31:0]       w_port__AXI_Matrix_0__ds3_rdata ;
    wire [31:0]       w_net__axi_addr_cfg_0__S_AXI_RDATA ; 

    wire [1:0]        w_port__axi_addr_cfg_0__S_AXI_RRESP ;
    wire [1:0]        w_port__AXI_Matrix_0__ds3_rresp ;
    wire [1:0]        w_net__axi_addr_cfg_0__S_AXI_RRESP ; 

    wire              w_port__axi_addr_cfg_0__S_AXI_RVALID ;
    wire              w_port__AXI_Matrix_0__ds3_rvalid ;
    wire              w_net__axi_addr_cfg_0__S_AXI_RVALID ; 

    wire              w_port__axi_addr_cfg_0__S_AXI_WREADY ;
    wire              w_port__AXI_Matrix_0__ds3_wready ;
    wire              w_net__axi_addr_cfg_0__S_AXI_WREADY ; 

    wire [7:0]        w_port__dvp_to_axis_0__cam_data ;
    wire [7:0]        w_net__cam_data ; 

    wire              w_port__dvp_to_axis_0__cam_href ;
    wire              w_net__cam_href ; 

    wire              w_port__dvp_to_axis_0__cam_pclk ;
    wire              w_net__cam_pclk ; 

    wire              w_port__dvp_to_axis_0__cam_vsync ;
    wire              w_net__cam_vsync ; 

    wire [63:0]       w_port__dvp_to_axis_0__m_axis_tdata ;
    wire [63:0]       w_port__VDMA_0__s_axis_s2mm_tdata ;
    wire [63:0]       w_net__dvp_to_axis_0__m_axis_tdata ; 

    wire              w_port__dvp_to_axis_0__m_axis_tlast ;
    wire              w_port__VDMA_0__s_axis_s2mm_tlast ;
    wire              w_net__dvp_to_axis_0__m_axis_tlast ; 

    wire              w_port__dvp_to_axis_0__m_axis_tvalid ;
    wire              w_port__VDMA_0__s_axis_s2mm_tvalid ;
    wire              w_net__dvp_to_axis_0__m_axis_tvalid ; 

    wire              w_port__dvp_to_axis_0__s2mm_fsync ;
    wire              w_port__VDMA_0__s2mm_fsync ;
    wire              w_net__dvp_to_axis_0__s2mm_fsync ; 

    wire              w_port__video_timing_generator_v01_1__s_axi_arready ;
    wire              w_port__AXI_Matrix_0__ds1_arready ;
    wire              w_net__video_timing_generator_v01_1__s_axi_arready ; 

    wire              w_port__video_timing_generator_v01_1__s_axi_awready ;
    wire              w_port__AXI_Matrix_0__ds1_awready ;
    wire              w_net__video_timing_generator_v01_1__s_axi_awready ; 

    wire [1:0]        w_port__video_timing_generator_v01_1__s_axi_bresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds1_bresp ;
    wire [1:0]        w_net__video_timing_generator_v01_1__s_axi_bresp ; 

    wire              w_port__video_timing_generator_v01_1__s_axi_bvalid ;
    wire              w_port__AXI_Matrix_0__ds1_bvalid ;
    wire              w_net__video_timing_generator_v01_1__s_axi_bvalid ; 

    wire [31:0]       w_port__video_timing_generator_v01_1__s_axi_rdata ;
    wire [31:0]       w_port__AXI_Matrix_0__ds1_rdata ;
    wire [31:0]       w_net__video_timing_generator_v01_1__s_axi_rdata ; 

    wire [1:0]        w_port__video_timing_generator_v01_1__s_axi_rresp ;
    wire [1:0]        w_port__AXI_Matrix_0__ds1_rresp ;
    wire [1:0]        w_net__video_timing_generator_v01_1__s_axi_rresp ; 

    wire              w_port__video_timing_generator_v01_1__s_axi_rvalid ;
    wire              w_port__AXI_Matrix_0__ds1_rvalid ;
    wire              w_net__video_timing_generator_v01_1__s_axi_rvalid ; 

    wire              w_port__video_timing_generator_v01_1__s_axi_wready ;
    wire              w_port__AXI_Matrix_0__ds1_wready ;
    wire              w_net__video_timing_generator_v01_1__s_axi_wready ; 

    wire              w_port__video_timing_generator_v01_1__vtg_active_video ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_active_video ;
    wire              w_net__video_timing_generator_v01_1__vtg_active_video ; 

    wire              w_port__video_timing_generator_v01_1__vtg_hblank ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_hblank ;
    wire              w_net__video_timing_generator_v01_1__vtg_hblank ; 

    wire              w_port__video_timing_generator_v01_1__vtg_hsync ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_hsync ;
    wire              w_net__video_timing_generator_v01_1__vtg_hsync ; 

    wire              w_port__video_timing_generator_v01_1__vtg_pclk ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_clk ;
    wire              w_net__video_timing_generator_v01_1__vtg_pclk ; 

    wire              w_port__video_timing_generator_v01_1__vtg_pclk_locked ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_ce ;
    wire              w_net__video_timing_generator_v01_1__vtg_pclk_locked ; 

    wire              w_port__video_timing_generator_v01_1__vtg_vblank ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_vblank ;
    wire              w_net__video_timing_generator_v01_1__vtg_vblank ; 

    wire              w_port__video_timing_generator_v01_1__vtg_vsync ;
    wire              w_port__AXI4_Stream_to_Video_Out_0__vtg_vsync ;
    wire              w_net__video_timing_generator_v01_1__vtg_vsync ; 


















    wire              w_port__PLL_0__clk5_out ;
    wire              w_port__video_timing_generator_v01_1__ref_clk ;
    wire              w_net__PLL_0__clk5_out ; 

    wire [0:0]        w_port__Constant_0__dout ;
    wire              w_port__Processor_System_Reset_0__aux_rst ;
    wire              w_port__Processor_System_Reset_0__system_rst ;
    wire [0:0]        w_net__Constant_0__dout ; 

    assign w_net__ARM_Processor_System_0__master_gp0_axi_araddr = w_port__ARM_Processor_System_0__master_gp0_axi_araddr ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_araddr = w_net__ARM_Processor_System_0__master_gp0_axi_araddr ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arburst = w_port__ARM_Processor_System_0__master_gp0_axi_arburst ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arburst = w_net__ARM_Processor_System_0__master_gp0_axi_arburst ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arcache = w_port__ARM_Processor_System_0__master_gp0_axi_arcache ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arcache = w_net__ARM_Processor_System_0__master_gp0_axi_arcache ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arid = w_port__ARM_Processor_System_0__master_gp0_axi_arid ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arid = w_net__ARM_Processor_System_0__master_gp0_axi_arid ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arlen = w_port__ARM_Processor_System_0__master_gp0_axi_arlen ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arlen = {4'b0,w_net__ARM_Processor_System_0__master_gp0_axi_arlen} ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arlock = w_port__ARM_Processor_System_0__master_gp0_axi_arlock ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arlock = w_net__ARM_Processor_System_0__master_gp0_axi_arlock ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arprot = w_port__ARM_Processor_System_0__master_gp0_axi_arprot ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arprot = w_net__ARM_Processor_System_0__master_gp0_axi_arprot ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arsize = w_port__ARM_Processor_System_0__master_gp0_axi_arsize ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arsize = {1'b0,w_net__ARM_Processor_System_0__master_gp0_axi_arsize} ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_arvalid = w_port__ARM_Processor_System_0__master_gp0_axi_arvalid ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_arvalid = w_net__ARM_Processor_System_0__master_gp0_axi_arvalid ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awaddr = w_port__ARM_Processor_System_0__master_gp0_axi_awaddr ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awaddr = w_net__ARM_Processor_System_0__master_gp0_axi_awaddr ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awburst = w_port__ARM_Processor_System_0__master_gp0_axi_awburst ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awburst = w_net__ARM_Processor_System_0__master_gp0_axi_awburst ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awcache = w_port__ARM_Processor_System_0__master_gp0_axi_awcache ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awcache = w_net__ARM_Processor_System_0__master_gp0_axi_awcache ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awid = w_port__ARM_Processor_System_0__master_gp0_axi_awid ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awid = w_net__ARM_Processor_System_0__master_gp0_axi_awid ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awlen = w_port__ARM_Processor_System_0__master_gp0_axi_awlen ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awlen = {4'b0,w_net__ARM_Processor_System_0__master_gp0_axi_awlen} ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awlock = w_port__ARM_Processor_System_0__master_gp0_axi_awlock ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awlock = w_net__ARM_Processor_System_0__master_gp0_axi_awlock ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awprot = w_port__ARM_Processor_System_0__master_gp0_axi_awprot ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awprot = w_net__ARM_Processor_System_0__master_gp0_axi_awprot ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awsize = w_port__ARM_Processor_System_0__master_gp0_axi_awsize ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awsize = {1'b0,w_net__ARM_Processor_System_0__master_gp0_axi_awsize} ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_awvalid = w_port__ARM_Processor_System_0__master_gp0_axi_awvalid ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_awvalid = w_net__ARM_Processor_System_0__master_gp0_axi_awvalid ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_bready = w_port__ARM_Processor_System_0__master_gp0_axi_bready ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_bready = w_net__ARM_Processor_System_0__master_gp0_axi_bready ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_rready = w_port__ARM_Processor_System_0__master_gp0_axi_rready ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_rready = w_net__ARM_Processor_System_0__master_gp0_axi_rready ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_wdata = w_port__ARM_Processor_System_0__master_gp0_axi_wdata ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_wdata = w_net__ARM_Processor_System_0__master_gp0_axi_wdata ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_wlast = w_port__ARM_Processor_System_0__master_gp0_axi_wlast ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_wlast = w_net__ARM_Processor_System_0__master_gp0_axi_wlast ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_wstrb = w_port__ARM_Processor_System_0__master_gp0_axi_wstrb ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_wstrb = w_net__ARM_Processor_System_0__master_gp0_axi_wstrb ;

    assign w_net__ARM_Processor_System_0__master_gp0_axi_wvalid = w_port__ARM_Processor_System_0__master_gp0_axi_wvalid ;
    assign w_port__AXI_Protocol_Converter_0__us_axi_wvalid = w_net__ARM_Processor_System_0__master_gp0_axi_wvalid ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_araddr = w_port__ARM_Processor_System_0__master_gp1_axi_araddr ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_araddr = w_net__ARM_Processor_System_0__master_gp1_axi_araddr ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arburst = w_port__ARM_Processor_System_0__master_gp1_axi_arburst ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arburst = w_net__ARM_Processor_System_0__master_gp1_axi_arburst ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arcache = w_port__ARM_Processor_System_0__master_gp1_axi_arcache ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arcache = w_net__ARM_Processor_System_0__master_gp1_axi_arcache ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arid = w_port__ARM_Processor_System_0__master_gp1_axi_arid ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arid = w_net__ARM_Processor_System_0__master_gp1_axi_arid ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arlen = w_port__ARM_Processor_System_0__master_gp1_axi_arlen ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arlen = {4'b0,w_net__ARM_Processor_System_0__master_gp1_axi_arlen} ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arlock = w_port__ARM_Processor_System_0__master_gp1_axi_arlock ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arlock = w_net__ARM_Processor_System_0__master_gp1_axi_arlock ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arprot = w_port__ARM_Processor_System_0__master_gp1_axi_arprot ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arprot = w_net__ARM_Processor_System_0__master_gp1_axi_arprot ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arsize = w_port__ARM_Processor_System_0__master_gp1_axi_arsize ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arsize = {1'b0,w_net__ARM_Processor_System_0__master_gp1_axi_arsize} ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_arvalid = w_port__ARM_Processor_System_0__master_gp1_axi_arvalid ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_arvalid = w_net__ARM_Processor_System_0__master_gp1_axi_arvalid ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awaddr = w_port__ARM_Processor_System_0__master_gp1_axi_awaddr ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awaddr = w_net__ARM_Processor_System_0__master_gp1_axi_awaddr ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awburst = w_port__ARM_Processor_System_0__master_gp1_axi_awburst ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awburst = w_net__ARM_Processor_System_0__master_gp1_axi_awburst ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awcache = w_port__ARM_Processor_System_0__master_gp1_axi_awcache ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awcache = w_net__ARM_Processor_System_0__master_gp1_axi_awcache ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awid = w_port__ARM_Processor_System_0__master_gp1_axi_awid ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awid = w_net__ARM_Processor_System_0__master_gp1_axi_awid ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awlen = w_port__ARM_Processor_System_0__master_gp1_axi_awlen ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awlen = {4'b0,w_net__ARM_Processor_System_0__master_gp1_axi_awlen} ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awlock = w_port__ARM_Processor_System_0__master_gp1_axi_awlock ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awlock = w_net__ARM_Processor_System_0__master_gp1_axi_awlock ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awprot = w_port__ARM_Processor_System_0__master_gp1_axi_awprot ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awprot = w_net__ARM_Processor_System_0__master_gp1_axi_awprot ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awsize = w_port__ARM_Processor_System_0__master_gp1_axi_awsize ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awsize = {1'b0,w_net__ARM_Processor_System_0__master_gp1_axi_awsize} ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_awvalid = w_port__ARM_Processor_System_0__master_gp1_axi_awvalid ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_awvalid = w_net__ARM_Processor_System_0__master_gp1_axi_awvalid ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_bready = w_port__ARM_Processor_System_0__master_gp1_axi_bready ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_bready = w_net__ARM_Processor_System_0__master_gp1_axi_bready ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_rready = w_port__ARM_Processor_System_0__master_gp1_axi_rready ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_rready = w_net__ARM_Processor_System_0__master_gp1_axi_rready ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_wdata = w_port__ARM_Processor_System_0__master_gp1_axi_wdata ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_wdata = w_net__ARM_Processor_System_0__master_gp1_axi_wdata ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_wlast = w_port__ARM_Processor_System_0__master_gp1_axi_wlast ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_wlast = w_net__ARM_Processor_System_0__master_gp1_axi_wlast ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_wstrb = w_port__ARM_Processor_System_0__master_gp1_axi_wstrb ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_wstrb = w_net__ARM_Processor_System_0__master_gp1_axi_wstrb ;

    assign w_net__ARM_Processor_System_0__master_gp1_axi_wvalid = w_port__ARM_Processor_System_0__master_gp1_axi_wvalid ;
    assign w_port__AXI_Protocol_Converter_1__us_axi_wvalid = w_net__ARM_Processor_System_0__master_gp1_axi_wvalid ;

    assign w_net__ARM_Processor_System_0__p2f_clk0 = w_port__ARM_Processor_System_0__p2f_clk0 ;
    assign w_port__PLL_0__refclk = w_net__ARM_Processor_System_0__p2f_clk0 ;
    assign p2f_clk0 = w_net__ARM_Processor_System_0__p2f_clk0 ;

    assign w_net__ARM_Processor_System_0__p2f_rst0_n = w_port__ARM_Processor_System_0__p2f_rst0_n ;
    assign w_port__Processor_System_Reset_0__external_reset = w_net__ARM_Processor_System_0__p2f_rst0_n ;

    assign w_net__ARM_Processor_System_0__slave_hp0_axi_arready = w_port__ARM_Processor_System_0__slave_hp0_axi_arready ;
    assign w_port__VDMA_0__m_axi_mm2s_arready = w_net__ARM_Processor_System_0__slave_hp0_axi_arready ;

    assign w_net__ARM_Processor_System_0__slave_hp0_axi_rdata = w_port__ARM_Processor_System_0__slave_hp0_axi_rdata ;
    assign w_port__VDMA_0__m_axi_mm2s_rdata = w_net__ARM_Processor_System_0__slave_hp0_axi_rdata ;

    assign w_net__ARM_Processor_System_0__slave_hp0_axi_rlast = w_port__ARM_Processor_System_0__slave_hp0_axi_rlast ;
    assign w_port__VDMA_0__m_axi_mm2s_rlast = w_net__ARM_Processor_System_0__slave_hp0_axi_rlast ;

    assign w_net__ARM_Processor_System_0__slave_hp0_axi_rresp = w_port__ARM_Processor_System_0__slave_hp0_axi_rresp ;
    assign w_port__VDMA_0__m_axi_mm2s_rresp = w_net__ARM_Processor_System_0__slave_hp0_axi_rresp ;

    assign w_net__ARM_Processor_System_0__slave_hp0_axi_rvalid = w_port__ARM_Processor_System_0__slave_hp0_axi_rvalid ;
    assign w_port__VDMA_0__m_axi_mm2s_rvalid = w_net__ARM_Processor_System_0__slave_hp0_axi_rvalid ;

    assign w_net__ARM_Processor_System_0__slave_hp1_axi_awready = w_port__ARM_Processor_System_0__slave_hp1_axi_awready ;
    assign w_port__VDMA_0__m_axi_s2mm_awready = w_net__ARM_Processor_System_0__slave_hp1_axi_awready ;

    assign w_net__ARM_Processor_System_0__slave_hp1_axi_bresp = w_port__ARM_Processor_System_0__slave_hp1_axi_bresp ;
    assign w_port__VDMA_0__m_axi_s2mm_bresp = w_net__ARM_Processor_System_0__slave_hp1_axi_bresp ;

    assign w_net__ARM_Processor_System_0__slave_hp1_axi_bvalid = w_port__ARM_Processor_System_0__slave_hp1_axi_bvalid ;
    assign w_port__VDMA_0__m_axi_s2mm_bvalid = w_net__ARM_Processor_System_0__slave_hp1_axi_bvalid ;

    assign w_net__ARM_Processor_System_0__slave_hp1_axi_wready = w_port__ARM_Processor_System_0__slave_hp1_axi_wready ;
    assign w_port__VDMA_0__m_axi_s2mm_wready = w_net__ARM_Processor_System_0__slave_hp1_axi_wready ;

    assign w_net__ARM_Processor_System_0__uart1_tx_out = w_port__ARM_Processor_System_0__uart1_tx_out ;
    assign UART1_uart1_tx_out = w_net__ARM_Processor_System_0__uart1_tx_out ;

    assign w_net__AXI4_Stream_to_Video_Out_0__s_axis_video_tready = w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tready ;
    assign w_port__VDMA_0__m_axis_mm2s_tready = vdma_tready ;

    assign w_net__AXI4_Stream_to_Video_Out_0__status = w_port__AXI4_Stream_to_Video_Out_0__status ;
    assign w_port__AXI_GPIO_0__gpio_io_i = w_net__AXI4_Stream_to_Video_Out_0__status ;

    assign w_net__AXI4_Stream_to_Video_Out_0__vid_active_video = w_port__AXI4_Stream_to_Video_Out_0__vid_active_video ;
    assign vid_active_video = w_net__AXI4_Stream_to_Video_Out_0__vid_active_video ;

    assign w_net__AXI4_Stream_to_Video_Out_0__vid_data = w_port__AXI4_Stream_to_Video_Out_0__vid_data ;
    assign vid_data = w_net__AXI4_Stream_to_Video_Out_0__vid_data ;

    assign w_net__AXI4_Stream_to_Video_Out_0__vid_hsync = w_port__AXI4_Stream_to_Video_Out_0__vid_hsync ;
    assign vid_hsync = w_net__AXI4_Stream_to_Video_Out_0__vid_hsync ;

    assign w_net__AXI4_Stream_to_Video_Out_0__vid_vsync = w_port__AXI4_Stream_to_Video_Out_0__vid_vsync ;
    assign vid_vsync = w_net__AXI4_Stream_to_Video_Out_0__vid_vsync ;

    assign w_net__AXI4_Stream_to_Video_Out_0__vtg_ce = w_port__AXI4_Stream_to_Video_Out_0__vtg_ce ;
    assign w_port__video_timing_generator_v01_1__vtg_ce = w_net__AXI4_Stream_to_Video_Out_0__vtg_ce ;

    assign w_net__AXI_GPIO_0__s_axi_arready = w_port__AXI_GPIO_0__s_axi_arready ;
    assign w_port__AXI_Matrix_0__ds0_arready = w_net__AXI_GPIO_0__s_axi_arready ;

    assign w_net__AXI_GPIO_0__s_axi_awready = w_port__AXI_GPIO_0__s_axi_awready ;
    assign w_port__AXI_Matrix_0__ds0_awready = w_net__AXI_GPIO_0__s_axi_awready ;

    assign w_net__AXI_GPIO_0__s_axi_bresp = w_port__AXI_GPIO_0__s_axi_bresp ;
    assign w_port__AXI_Matrix_0__ds0_bresp = w_net__AXI_GPIO_0__s_axi_bresp ;

    assign w_net__AXI_GPIO_0__s_axi_bvalid = w_port__AXI_GPIO_0__s_axi_bvalid ;
    assign w_port__AXI_Matrix_0__ds0_bvalid = w_net__AXI_GPIO_0__s_axi_bvalid ;

    assign w_net__AXI_GPIO_0__s_axi_rdata = w_port__AXI_GPIO_0__s_axi_rdata ;
    assign w_port__AXI_Matrix_0__ds0_rdata = w_net__AXI_GPIO_0__s_axi_rdata ;

    assign w_net__AXI_GPIO_0__s_axi_rresp = w_port__AXI_GPIO_0__s_axi_rresp ;
    assign w_port__AXI_Matrix_0__ds0_rresp = w_net__AXI_GPIO_0__s_axi_rresp ;

    assign w_net__AXI_GPIO_0__s_axi_rvalid = w_port__AXI_GPIO_0__s_axi_rvalid ;
    assign w_port__AXI_Matrix_0__ds0_rvalid = w_net__AXI_GPIO_0__s_axi_rvalid ;

    assign w_net__AXI_GPIO_0__s_axi_wready = w_port__AXI_GPIO_0__s_axi_wready ;
    assign w_port__AXI_Matrix_0__ds0_wready = w_net__AXI_GPIO_0__s_axi_wready ;

    assign w_net__AXI_IIC_0__us_axi_arready = w_port__AXI_IIC_0__us_axi_arready ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_arready = w_net__AXI_IIC_0__us_axi_arready ;

    assign w_net__AXI_IIC_0__us_axi_awready = w_port__AXI_IIC_0__us_axi_awready ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_awready = w_net__AXI_IIC_0__us_axi_awready ;

    assign w_net__AXI_IIC_0__us_axi_bresp = w_port__AXI_IIC_0__us_axi_bresp ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_bresp = w_net__AXI_IIC_0__us_axi_bresp ;

    assign w_net__AXI_IIC_0__us_axi_bvalid = w_port__AXI_IIC_0__us_axi_bvalid ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_bvalid = w_net__AXI_IIC_0__us_axi_bvalid ;

    assign w_net__AXI_IIC_0__us_axi_rdata = w_port__AXI_IIC_0__us_axi_rdata ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_rdata = w_net__AXI_IIC_0__us_axi_rdata ;

    assign w_net__AXI_IIC_0__us_axi_rresp = w_port__AXI_IIC_0__us_axi_rresp ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_rresp = w_net__AXI_IIC_0__us_axi_rresp ;

    assign w_net__AXI_IIC_0__us_axi_rvalid = w_port__AXI_IIC_0__us_axi_rvalid ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_rvalid = w_net__AXI_IIC_0__us_axi_rvalid ;

    assign w_net__AXI_IIC_0__us_axi_wready = w_port__AXI_IIC_0__us_axi_wready ;
    assign w_port__AXI_Protocol_Converter_1__ds_axi_wready = w_net__AXI_IIC_0__us_axi_wready ;

    assign w_net__AXI_Matrix_0__ds0_araddr = w_port__AXI_Matrix_0__ds0_araddr ;
    assign w_port__AXI_GPIO_0__s_axi_araddr = w_net__AXI_Matrix_0__ds0_araddr ;

    assign w_net__AXI_Matrix_0__ds0_arvalid = w_port__AXI_Matrix_0__ds0_arvalid ;
    assign w_port__AXI_GPIO_0__s_axi_arvalid = w_net__AXI_Matrix_0__ds0_arvalid ;

    assign w_net__AXI_Matrix_0__ds0_awaddr = w_port__AXI_Matrix_0__ds0_awaddr ;
    assign w_port__AXI_GPIO_0__s_axi_awaddr = w_net__AXI_Matrix_0__ds0_awaddr ;

    assign w_net__AXI_Matrix_0__ds0_awvalid = w_port__AXI_Matrix_0__ds0_awvalid ;
    assign w_port__AXI_GPIO_0__s_axi_awvalid = w_net__AXI_Matrix_0__ds0_awvalid ;

    assign w_net__AXI_Matrix_0__ds0_bready = w_port__AXI_Matrix_0__ds0_bready ;
    assign w_port__AXI_GPIO_0__s_axi_bready = w_net__AXI_Matrix_0__ds0_bready ;

    assign w_net__AXI_Matrix_0__ds0_rready = w_port__AXI_Matrix_0__ds0_rready ;
    assign w_port__AXI_GPIO_0__s_axi_rready = w_net__AXI_Matrix_0__ds0_rready ;

    assign w_net__AXI_Matrix_0__ds0_wdata = w_port__AXI_Matrix_0__ds0_wdata ;
    assign w_port__AXI_GPIO_0__s_axi_wdata = w_net__AXI_Matrix_0__ds0_wdata ;

    assign w_net__AXI_Matrix_0__ds0_wstrb = w_port__AXI_Matrix_0__ds0_wstrb ;
    assign w_port__AXI_GPIO_0__s_axi_wstrb = w_net__AXI_Matrix_0__ds0_wstrb ;

    assign w_net__AXI_Matrix_0__ds0_wvalid = w_port__AXI_Matrix_0__ds0_wvalid ;
    assign w_port__AXI_GPIO_0__s_axi_wvalid = w_net__AXI_Matrix_0__ds0_wvalid ;

    assign w_net__AXI_Matrix_0__ds1_araddr = w_port__AXI_Matrix_0__ds1_araddr ;
    assign w_port__video_timing_generator_v01_1__s_axi_araddr = w_net__AXI_Matrix_0__ds1_araddr ;

    assign w_net__AXI_Matrix_0__ds1_arvalid = w_port__AXI_Matrix_0__ds1_arvalid ;
    assign w_port__video_timing_generator_v01_1__s_axi_arvalid = w_net__AXI_Matrix_0__ds1_arvalid ;

    assign w_net__AXI_Matrix_0__ds1_awaddr = w_port__AXI_Matrix_0__ds1_awaddr ;
    assign w_port__video_timing_generator_v01_1__s_axi_awaddr = w_net__AXI_Matrix_0__ds1_awaddr ;

    assign w_net__AXI_Matrix_0__ds1_awvalid = w_port__AXI_Matrix_0__ds1_awvalid ;
    assign w_port__video_timing_generator_v01_1__s_axi_awvalid = w_net__AXI_Matrix_0__ds1_awvalid ;

    assign w_net__AXI_Matrix_0__ds1_bready = w_port__AXI_Matrix_0__ds1_bready ;
    assign w_port__video_timing_generator_v01_1__s_axi_bready = w_net__AXI_Matrix_0__ds1_bready ;

    assign w_net__AXI_Matrix_0__ds1_rready = w_port__AXI_Matrix_0__ds1_rready ;
    assign w_port__video_timing_generator_v01_1__s_axi_rready = w_net__AXI_Matrix_0__ds1_rready ;

    assign w_net__AXI_Matrix_0__ds1_wdata = w_port__AXI_Matrix_0__ds1_wdata ;
    assign w_port__video_timing_generator_v01_1__s_axi_wdata = w_net__AXI_Matrix_0__ds1_wdata ;

    assign w_net__AXI_Matrix_0__ds1_wstrb = w_port__AXI_Matrix_0__ds1_wstrb ;
    assign w_port__video_timing_generator_v01_1__s_axi_wstrb = w_net__AXI_Matrix_0__ds1_wstrb ;

    assign w_net__AXI_Matrix_0__ds1_wvalid = w_port__AXI_Matrix_0__ds1_wvalid ;
    assign w_port__video_timing_generator_v01_1__s_axi_wvalid = w_net__AXI_Matrix_0__ds1_wvalid ;

    assign w_net__AXI_Matrix_0__ds2_araddr = w_port__AXI_Matrix_0__ds2_araddr ;
    assign w_port__VDMA_0__axi_lite_araddr = w_net__AXI_Matrix_0__ds2_araddr ;

    assign w_net__AXI_Matrix_0__ds2_arvalid = w_port__AXI_Matrix_0__ds2_arvalid ;
    assign w_port__VDMA_0__axi_lite_arvalid = w_net__AXI_Matrix_0__ds2_arvalid ;

    assign w_net__AXI_Matrix_0__ds2_awaddr = w_port__AXI_Matrix_0__ds2_awaddr ;
    assign w_port__VDMA_0__axi_lite_awaddr = w_net__AXI_Matrix_0__ds2_awaddr ;

    assign w_net__AXI_Matrix_0__ds2_awvalid = w_port__AXI_Matrix_0__ds2_awvalid ;
    assign w_port__VDMA_0__axi_lite_awvalid = w_net__AXI_Matrix_0__ds2_awvalid ;

    assign w_net__AXI_Matrix_0__ds2_bready = w_port__AXI_Matrix_0__ds2_bready ;
    assign w_port__VDMA_0__axi_lite_bready = w_net__AXI_Matrix_0__ds2_bready ;

    assign w_net__AXI_Matrix_0__ds2_rready = w_port__AXI_Matrix_0__ds2_rready ;
    assign w_port__VDMA_0__axi_lite_rready = w_net__AXI_Matrix_0__ds2_rready ;

    assign w_net__AXI_Matrix_0__ds2_wdata = w_port__AXI_Matrix_0__ds2_wdata ;
    assign w_port__VDMA_0__axi_lite_wdata = w_net__AXI_Matrix_0__ds2_wdata ;

    assign w_net__AXI_Matrix_0__ds2_wvalid = w_port__AXI_Matrix_0__ds2_wvalid ;
    assign w_port__VDMA_0__axi_lite_wvalid = w_net__AXI_Matrix_0__ds2_wvalid ;

    assign w_net__AXI_Matrix_0__ds3_araddr = w_port__AXI_Matrix_0__ds3_araddr ;
    assign w_port__axi_addr_cfg_0__S_AXI_ARADDR = w_net__AXI_Matrix_0__ds3_araddr ;

    assign w_net__AXI_Matrix_0__ds3_arprot = w_port__AXI_Matrix_0__ds3_arprot ;
    assign w_port__axi_addr_cfg_0__S_AXI_ARPROT = w_net__AXI_Matrix_0__ds3_arprot ;

    assign w_net__AXI_Matrix_0__ds3_arvalid = w_port__AXI_Matrix_0__ds3_arvalid ;
    assign w_port__axi_addr_cfg_0__S_AXI_ARVALID = w_net__AXI_Matrix_0__ds3_arvalid ;

    assign w_net__AXI_Matrix_0__ds3_awaddr = w_port__AXI_Matrix_0__ds3_awaddr ;
    assign w_port__axi_addr_cfg_0__S_AXI_AWADDR = w_net__AXI_Matrix_0__ds3_awaddr ;

    assign w_net__AXI_Matrix_0__ds3_awprot = w_port__AXI_Matrix_0__ds3_awprot ;
    assign w_port__axi_addr_cfg_0__S_AXI_AWPROT = w_net__AXI_Matrix_0__ds3_awprot ;

    assign w_net__AXI_Matrix_0__ds3_awvalid = w_port__AXI_Matrix_0__ds3_awvalid ;
    assign w_port__axi_addr_cfg_0__S_AXI_AWVALID = w_net__AXI_Matrix_0__ds3_awvalid ;

    assign w_net__AXI_Matrix_0__ds3_bready = w_port__AXI_Matrix_0__ds3_bready ;
    assign w_port__axi_addr_cfg_0__S_AXI_BREADY = w_net__AXI_Matrix_0__ds3_bready ;

    assign w_net__AXI_Matrix_0__ds3_rready = w_port__AXI_Matrix_0__ds3_rready ;
    assign w_port__axi_addr_cfg_0__S_AXI_RREADY = w_net__AXI_Matrix_0__ds3_rready ;

    assign w_net__AXI_Matrix_0__ds3_wdata = w_port__AXI_Matrix_0__ds3_wdata ;
    assign w_port__axi_addr_cfg_0__S_AXI_WDATA = w_net__AXI_Matrix_0__ds3_wdata ;

    assign w_net__AXI_Matrix_0__ds3_wstrb = w_port__AXI_Matrix_0__ds3_wstrb ;
    assign w_port__axi_addr_cfg_0__S_AXI_WSTRB = w_net__AXI_Matrix_0__ds3_wstrb ;

    assign w_net__AXI_Matrix_0__ds3_wvalid = w_port__AXI_Matrix_0__ds3_wvalid ;
    assign w_port__axi_addr_cfg_0__S_AXI_WVALID = w_net__AXI_Matrix_0__ds3_wvalid ;

    assign w_net__AXI_Matrix_0__us0_arready = w_port__AXI_Matrix_0__us0_arready ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_arready = w_net__AXI_Matrix_0__us0_arready ;

    assign w_net__AXI_Matrix_0__us0_awready = w_port__AXI_Matrix_0__us0_awready ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_awready = w_net__AXI_Matrix_0__us0_awready ;

    assign w_net__AXI_Matrix_0__us0_bresp = w_port__AXI_Matrix_0__us0_bresp ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_bresp = w_net__AXI_Matrix_0__us0_bresp ;

    assign w_net__AXI_Matrix_0__us0_bvalid = w_port__AXI_Matrix_0__us0_bvalid ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_bvalid = w_net__AXI_Matrix_0__us0_bvalid ;

    assign w_net__AXI_Matrix_0__us0_rdata = w_port__AXI_Matrix_0__us0_rdata ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_rdata = w_net__AXI_Matrix_0__us0_rdata ;

    assign w_net__AXI_Matrix_0__us0_rresp = w_port__AXI_Matrix_0__us0_rresp ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_rresp = w_net__AXI_Matrix_0__us0_rresp ;

    assign w_net__AXI_Matrix_0__us0_rvalid = w_port__AXI_Matrix_0__us0_rvalid ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_rvalid = w_net__AXI_Matrix_0__us0_rvalid ;

    assign w_net__AXI_Matrix_0__us0_wready = w_port__AXI_Matrix_0__us0_wready ;
    assign w_port__AXI_Protocol_Converter_0__ds_axi_wready = w_net__AXI_Matrix_0__us0_wready ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_araddr = w_port__AXI_Protocol_Converter_0__ds_axi_araddr ;
    assign w_port__AXI_Matrix_0__us0_araddr = w_net__AXI_Protocol_Converter_0__ds_axi_araddr ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_arprot = w_port__AXI_Protocol_Converter_0__ds_axi_arprot ;
    assign w_port__AXI_Matrix_0__us0_arprot = w_net__AXI_Protocol_Converter_0__ds_axi_arprot ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_arvalid = w_port__AXI_Protocol_Converter_0__ds_axi_arvalid ;
    assign w_port__AXI_Matrix_0__us0_arvalid = w_net__AXI_Protocol_Converter_0__ds_axi_arvalid ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_awaddr = w_port__AXI_Protocol_Converter_0__ds_axi_awaddr ;
    assign w_port__AXI_Matrix_0__us0_awaddr = w_net__AXI_Protocol_Converter_0__ds_axi_awaddr ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_awprot = w_port__AXI_Protocol_Converter_0__ds_axi_awprot ;
    assign w_port__AXI_Matrix_0__us0_awprot = w_net__AXI_Protocol_Converter_0__ds_axi_awprot ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_awvalid = w_port__AXI_Protocol_Converter_0__ds_axi_awvalid ;
    assign w_port__AXI_Matrix_0__us0_awvalid = w_net__AXI_Protocol_Converter_0__ds_axi_awvalid ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_bready = w_port__AXI_Protocol_Converter_0__ds_axi_bready ;
    assign w_port__AXI_Matrix_0__us0_bready = w_net__AXI_Protocol_Converter_0__ds_axi_bready ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_rready = w_port__AXI_Protocol_Converter_0__ds_axi_rready ;
    assign w_port__AXI_Matrix_0__us0_rready = w_net__AXI_Protocol_Converter_0__ds_axi_rready ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_wdata = w_port__AXI_Protocol_Converter_0__ds_axi_wdata ;
    assign w_port__AXI_Matrix_0__us0_wdata = w_net__AXI_Protocol_Converter_0__ds_axi_wdata ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_wstrb = w_port__AXI_Protocol_Converter_0__ds_axi_wstrb ;
    assign w_port__AXI_Matrix_0__us0_wstrb = w_net__AXI_Protocol_Converter_0__ds_axi_wstrb ;

    assign w_net__AXI_Protocol_Converter_0__ds_axi_wvalid = w_port__AXI_Protocol_Converter_0__ds_axi_wvalid ;
    assign w_port__AXI_Matrix_0__us0_wvalid = w_net__AXI_Protocol_Converter_0__ds_axi_wvalid ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_arready = w_port__AXI_Protocol_Converter_0__us_axi_arready ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_arready = w_net__AXI_Protocol_Converter_0__us_axi_arready ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_awready = w_port__AXI_Protocol_Converter_0__us_axi_awready ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_awready = w_net__AXI_Protocol_Converter_0__us_axi_awready ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_bid = w_port__AXI_Protocol_Converter_0__us_axi_bid ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_bid = w_net__AXI_Protocol_Converter_0__us_axi_bid ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_bresp = w_port__AXI_Protocol_Converter_0__us_axi_bresp ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_bresp = w_net__AXI_Protocol_Converter_0__us_axi_bresp ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_bvalid = w_port__AXI_Protocol_Converter_0__us_axi_bvalid ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_bvalid = w_net__AXI_Protocol_Converter_0__us_axi_bvalid ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_rdata = w_port__AXI_Protocol_Converter_0__us_axi_rdata ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_rdata = w_net__AXI_Protocol_Converter_0__us_axi_rdata ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_rid = w_port__AXI_Protocol_Converter_0__us_axi_rid ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_rid = w_net__AXI_Protocol_Converter_0__us_axi_rid ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_rlast = w_port__AXI_Protocol_Converter_0__us_axi_rlast ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_rlast = w_net__AXI_Protocol_Converter_0__us_axi_rlast ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_rresp = w_port__AXI_Protocol_Converter_0__us_axi_rresp ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_rresp = w_net__AXI_Protocol_Converter_0__us_axi_rresp ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_rvalid = w_port__AXI_Protocol_Converter_0__us_axi_rvalid ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_rvalid = w_net__AXI_Protocol_Converter_0__us_axi_rvalid ;

    assign w_net__AXI_Protocol_Converter_0__us_axi_wready = w_port__AXI_Protocol_Converter_0__us_axi_wready ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_wready = w_net__AXI_Protocol_Converter_0__us_axi_wready ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_araddr = w_port__AXI_Protocol_Converter_1__ds_axi_araddr ;
    assign w_port__AXI_IIC_0__us_axi_araddr = w_net__AXI_Protocol_Converter_1__ds_axi_araddr ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_arvalid = w_port__AXI_Protocol_Converter_1__ds_axi_arvalid ;
    assign w_port__AXI_IIC_0__us_axi_arvalid = w_net__AXI_Protocol_Converter_1__ds_axi_arvalid ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_awaddr = w_port__AXI_Protocol_Converter_1__ds_axi_awaddr ;
    assign w_port__AXI_IIC_0__us_axi_awaddr = w_net__AXI_Protocol_Converter_1__ds_axi_awaddr ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_awvalid = w_port__AXI_Protocol_Converter_1__ds_axi_awvalid ;
    assign w_port__AXI_IIC_0__us_axi_awvalid = w_net__AXI_Protocol_Converter_1__ds_axi_awvalid ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_bready = w_port__AXI_Protocol_Converter_1__ds_axi_bready ;
    assign w_port__AXI_IIC_0__us_axi_bready = w_net__AXI_Protocol_Converter_1__ds_axi_bready ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_rready = w_port__AXI_Protocol_Converter_1__ds_axi_rready ;
    assign w_port__AXI_IIC_0__us_axi_rready = w_net__AXI_Protocol_Converter_1__ds_axi_rready ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_wdata = w_port__AXI_Protocol_Converter_1__ds_axi_wdata ;
    assign w_port__AXI_IIC_0__us_axi_wdata = w_net__AXI_Protocol_Converter_1__ds_axi_wdata ;

    assign w_net__AXI_Protocol_Converter_1__ds_axi_wvalid = w_port__AXI_Protocol_Converter_1__ds_axi_wvalid ;
    assign w_port__AXI_IIC_0__us_axi_wvalid = w_net__AXI_Protocol_Converter_1__ds_axi_wvalid ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_arready = w_port__AXI_Protocol_Converter_1__us_axi_arready ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_arready = w_net__AXI_Protocol_Converter_1__us_axi_arready ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_awready = w_port__AXI_Protocol_Converter_1__us_axi_awready ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_awready = w_net__AXI_Protocol_Converter_1__us_axi_awready ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_bid = w_port__AXI_Protocol_Converter_1__us_axi_bid ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_bid = w_net__AXI_Protocol_Converter_1__us_axi_bid ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_bresp = w_port__AXI_Protocol_Converter_1__us_axi_bresp ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_bresp = w_net__AXI_Protocol_Converter_1__us_axi_bresp ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_bvalid = w_port__AXI_Protocol_Converter_1__us_axi_bvalid ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_bvalid = w_net__AXI_Protocol_Converter_1__us_axi_bvalid ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_rdata = w_port__AXI_Protocol_Converter_1__us_axi_rdata ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_rdata = w_net__AXI_Protocol_Converter_1__us_axi_rdata ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_rid = w_port__AXI_Protocol_Converter_1__us_axi_rid ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_rid = w_net__AXI_Protocol_Converter_1__us_axi_rid ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_rlast = w_port__AXI_Protocol_Converter_1__us_axi_rlast ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_rlast = w_net__AXI_Protocol_Converter_1__us_axi_rlast ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_rresp = w_port__AXI_Protocol_Converter_1__us_axi_rresp ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_rresp = w_net__AXI_Protocol_Converter_1__us_axi_rresp ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_rvalid = w_port__AXI_Protocol_Converter_1__us_axi_rvalid ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_rvalid = w_net__AXI_Protocol_Converter_1__us_axi_rvalid ;

    assign w_net__AXI_Protocol_Converter_1__us_axi_wready = w_port__AXI_Protocol_Converter_1__us_axi_wready ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_wready = w_net__AXI_Protocol_Converter_1__us_axi_wready ;

    assign w_net__Concat_0__Dout = w_port__Concat_0__Dout ;
    assign w_port__ARM_Processor_System_0__f2p_irq = w_net__Concat_0__Dout ;

    assign w_net__PLL_0__clk0_out = w_port__PLL_0__clk0_out ;
    assign w_port__ARM_Processor_System_0__master_gp0_axi_aclk = w_net__PLL_0__clk0_out ;
    assign w_port__AXI_Matrix_0__aclk = w_net__PLL_0__clk0_out ;
    assign w_port__VDMA_0__s_axi_lite_aclk = w_net__PLL_0__clk0_out ;
    assign w_port__video_timing_generator_v01_1__aclk = w_net__PLL_0__clk0_out ;
    assign w_port__AXI_Protocol_Converter_0__aclk = w_net__PLL_0__clk0_out ;
    assign w_port__AXI_GPIO_0__s_axi_aclk = w_net__PLL_0__clk0_out ;
    assign w_port__axi_addr_cfg_0__S_AXI_ACLK = w_net__PLL_0__clk0_out ;
    assign w_port__dvp_to_axis_0__aclk = w_net__PLL_0__clk0_out ;
    assign w_port__VDMA_0__s_axis_s2mm_aclk = w_net__PLL_0__clk0_out ;

    assign w_net__PLL_0__clk1_out = w_port__PLL_0__clk1_out ;
    assign pll_clk1 = w_net__PLL_0__clk1_out ;

    assign w_net__PLL_0__clk2_out = w_port__PLL_0__clk2_out ;
    assign w_port__VDMA_0__m_axis_mm2s_aclk = hdmi_pixel_clk ;
    assign w_port__AXI4_Stream_to_Video_Out_0__aclk = w_net__PLL_0__clk2_out ;
    assign w_port__VDMA_0__m_axi_mm2s_aclk = w_net__PLL_0__clk2_out ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_aclk = w_net__PLL_0__clk2_out ;
    assign w_port__VDMA_0__m_axi_s2mm_aclk = w_net__PLL_0__clk2_out ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_aclk = w_net__PLL_0__clk2_out ;

    assign w_net__PLL_0__clk3_out = w_port__PLL_0__clk3_out ;
    assign w_port__AXI_IIC_0__aclk = w_net__PLL_0__clk3_out ;
    assign w_port__ARM_Processor_System_0__master_gp1_axi_aclk = w_net__PLL_0__clk3_out ;
    assign w_port__AXI_Protocol_Converter_1__aclk = w_net__PLL_0__clk3_out ;

    assign w_net__PLL_0__clk4_out = w_port__PLL_0__clk4_out ;
    assign w_port__Processor_System_Reset_0__clk = w_net__PLL_0__clk4_out ;

    assign w_net__PLL_0__lock = w_port__PLL_0__lock ;
    assign w_port__Processor_System_Reset_0__pll_locked = w_net__PLL_0__lock ;
    assign w_port__AXI4_Stream_to_Video_Out_0__aclken = w_net__PLL_0__lock ;

    assign w_net__Processor_System_Reset_0__peripheral_aresetn = w_port__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI_Matrix_0__aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__VDMA_0__resetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI4_Stream_to_Video_Out_0__aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__video_timing_generator_v01_1__arst_n = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI_Protocol_Converter_0__aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI_GPIO_0__s_axi_aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__axi_addr_cfg_0__S_AXI_ARESETN = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI_Protocol_Converter_1__aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__AXI_IIC_0__aresetn = w_net__Processor_System_Reset_0__peripheral_aresetn ;
    assign w_port__dvp_to_axis_0__rst_n = w_net__Processor_System_Reset_0__peripheral_aresetn ;

    assign w_net__UART1_uart1_rx_in = UART1_uart1_rx_in ;
    assign w_port__ARM_Processor_System_0__uart1_rx_in = w_net__UART1_uart1_rx_in ;

    assign w_net__VDMA_0__axi_lite_arready = w_port__VDMA_0__axi_lite_arready ;
    assign w_port__AXI_Matrix_0__ds2_arready = w_net__VDMA_0__axi_lite_arready ;

    assign w_net__VDMA_0__axi_lite_awready = w_port__VDMA_0__axi_lite_awready ;
    assign w_port__AXI_Matrix_0__ds2_awready = w_net__VDMA_0__axi_lite_awready ;

    assign w_net__VDMA_0__axi_lite_bresp = w_port__VDMA_0__axi_lite_bresp ;
    assign w_port__AXI_Matrix_0__ds2_bresp = w_net__VDMA_0__axi_lite_bresp ;

    assign w_net__VDMA_0__axi_lite_bvalid = w_port__VDMA_0__axi_lite_bvalid ;
    assign w_port__AXI_Matrix_0__ds2_bvalid = w_net__VDMA_0__axi_lite_bvalid ;

    assign w_net__VDMA_0__axi_lite_rdata = w_port__VDMA_0__axi_lite_rdata ;
    assign w_port__AXI_Matrix_0__ds2_rdata = w_net__VDMA_0__axi_lite_rdata ;

    assign w_net__VDMA_0__axi_lite_rresp = w_port__VDMA_0__axi_lite_rresp ;
    assign w_port__AXI_Matrix_0__ds2_rresp = w_net__VDMA_0__axi_lite_rresp ;

    assign w_net__VDMA_0__axi_lite_rvalid = w_port__VDMA_0__axi_lite_rvalid ;
    assign w_port__AXI_Matrix_0__ds2_rvalid = w_net__VDMA_0__axi_lite_rvalid ;

    assign w_net__VDMA_0__axi_lite_wready = w_port__VDMA_0__axi_lite_wready ;
    assign w_port__AXI_Matrix_0__ds2_wready = w_net__VDMA_0__axi_lite_wready ;

    assign w_net__VDMA_0__m_axi_mm2s_araddr = w_port__VDMA_0__m_axi_mm2s_araddr ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_araddr = {1'b0,w_net__VDMA_0__m_axi_mm2s_araddr} ;

    assign w_net__VDMA_0__m_axi_mm2s_arburst = w_port__VDMA_0__m_axi_mm2s_arburst ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arburst = w_net__VDMA_0__m_axi_mm2s_arburst ;

    assign w_net__VDMA_0__m_axi_mm2s_arcache = w_port__VDMA_0__m_axi_mm2s_arcache ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arcache = w_net__VDMA_0__m_axi_mm2s_arcache ;

    assign w_net__VDMA_0__m_axi_mm2s_arlen = w_port__VDMA_0__m_axi_mm2s_arlen ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arlen = w_net__VDMA_0__m_axi_mm2s_arlen ;

    assign w_net__VDMA_0__m_axi_mm2s_arprot = w_port__VDMA_0__m_axi_mm2s_arprot ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arprot = w_net__VDMA_0__m_axi_mm2s_arprot ;

    assign w_net__VDMA_0__m_axi_mm2s_arsize = w_port__VDMA_0__m_axi_mm2s_arsize ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arsize = w_net__VDMA_0__m_axi_mm2s_arsize ;

    assign w_net__VDMA_0__m_axi_mm2s_arvalid = w_port__VDMA_0__m_axi_mm2s_arvalid ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_arvalid = w_net__VDMA_0__m_axi_mm2s_arvalid ;

    assign w_net__VDMA_0__m_axi_mm2s_rready = w_port__VDMA_0__m_axi_mm2s_rready ;
    assign w_port__ARM_Processor_System_0__slave_hp0_axi_rready = w_net__VDMA_0__m_axi_mm2s_rready ;

    assign w_net__VDMA_0__m_axi_s2mm_awaddr = w_port__VDMA_0__m_axi_s2mm_awaddr ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awaddr = {1'b0,w_net__VDMA_0__m_axi_s2mm_awaddr} ;

    assign w_net__VDMA_0__m_axi_s2mm_awburst = w_port__VDMA_0__m_axi_s2mm_awburst ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awburst = w_net__VDMA_0__m_axi_s2mm_awburst ;

    assign w_net__VDMA_0__m_axi_s2mm_awcache = w_port__VDMA_0__m_axi_s2mm_awcache ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awcache = w_net__VDMA_0__m_axi_s2mm_awcache ;

    assign w_net__VDMA_0__m_axi_s2mm_awlen = w_port__VDMA_0__m_axi_s2mm_awlen ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awlen = w_net__VDMA_0__m_axi_s2mm_awlen ;

    assign w_net__VDMA_0__m_axi_s2mm_awprot = w_port__VDMA_0__m_axi_s2mm_awprot ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awprot = w_net__VDMA_0__m_axi_s2mm_awprot ;

    assign w_net__VDMA_0__m_axi_s2mm_awsize = w_port__VDMA_0__m_axi_s2mm_awsize ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awsize = w_net__VDMA_0__m_axi_s2mm_awsize ;

    assign w_net__VDMA_0__m_axi_s2mm_awvalid = w_port__VDMA_0__m_axi_s2mm_awvalid ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_awvalid = w_net__VDMA_0__m_axi_s2mm_awvalid ;

    assign w_net__VDMA_0__m_axi_s2mm_bready = w_port__VDMA_0__m_axi_s2mm_bready ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_bready = w_net__VDMA_0__m_axi_s2mm_bready ;

    assign w_net__VDMA_0__m_axi_s2mm_wdata = w_port__VDMA_0__m_axi_s2mm_wdata ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_wdata = w_net__VDMA_0__m_axi_s2mm_wdata ;

    assign w_net__VDMA_0__m_axi_s2mm_wlast = w_port__VDMA_0__m_axi_s2mm_wlast ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_wlast = w_net__VDMA_0__m_axi_s2mm_wlast ;

    assign w_net__VDMA_0__m_axi_s2mm_wstrb = w_port__VDMA_0__m_axi_s2mm_wstrb ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_wstrb = w_net__VDMA_0__m_axi_s2mm_wstrb ;

    assign w_net__VDMA_0__m_axi_s2mm_wvalid = w_port__VDMA_0__m_axi_s2mm_wvalid ;
    assign w_port__ARM_Processor_System_0__slave_hp1_axi_wvalid = w_net__VDMA_0__m_axi_s2mm_wvalid ;

    assign w_net__VDMA_0__m_axis_mm2s_tdata = w_port__VDMA_0__m_axis_mm2s_tdata ;
    assign w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tdata = 24'd0 ;
    assign vdma_tdata = w_net__VDMA_0__m_axis_mm2s_tdata ;

    assign w_net__VDMA_0__m_axis_mm2s_tlast = w_port__VDMA_0__m_axis_mm2s_tlast ;
    assign w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tlast = 1'b0 ;
    assign vdma_tlast = w_net__VDMA_0__m_axis_mm2s_tlast ;

    assign w_net__VDMA_0__m_axis_mm2s_tuser = w_port__VDMA_0__m_axis_mm2s_tuser ;
    assign w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tuser = 1'b0 ;
    assign vdma_tuser = w_net__VDMA_0__m_axis_mm2s_tuser ;

    assign w_net__VDMA_0__m_axis_mm2s_tvalid = w_port__VDMA_0__m_axis_mm2s_tvalid ;
    assign w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tvalid = 1'b0 ;
    assign vdma_tvalid = w_net__VDMA_0__m_axis_mm2s_tvalid ;

    assign w_net__VDMA_0__mm2s_introut = w_port__VDMA_0__mm2s_introut ;
    assign w_port__Concat_0__In0 = w_net__VDMA_0__mm2s_introut ;

    assign w_net__VDMA_0__s2mm_introut = w_port__VDMA_0__s2mm_introut ;
    assign w_port__Concat_0__In1 = w_net__VDMA_0__s2mm_introut ;

    assign w_net__VDMA_0__s_axis_s2mm_tready = w_port__VDMA_0__s_axis_s2mm_tready ;
    assign w_port__dvp_to_axis_0__m_axis_tready = w_net__VDMA_0__s_axis_s2mm_tready ;

    assign w_net__axi_addr_cfg_0__S_AXI_ARREADY = w_port__axi_addr_cfg_0__S_AXI_ARREADY ;
    assign w_port__AXI_Matrix_0__ds3_arready = w_net__axi_addr_cfg_0__S_AXI_ARREADY ;

    assign w_net__axi_addr_cfg_0__S_AXI_AWREADY = w_port__axi_addr_cfg_0__S_AXI_AWREADY ;
    assign w_port__AXI_Matrix_0__ds3_awready = w_net__axi_addr_cfg_0__S_AXI_AWREADY ;

    assign w_net__axi_addr_cfg_0__S_AXI_BRESP = w_port__axi_addr_cfg_0__S_AXI_BRESP ;
    assign w_port__AXI_Matrix_0__ds3_bresp = w_net__axi_addr_cfg_0__S_AXI_BRESP ;

    assign w_net__axi_addr_cfg_0__S_AXI_BVALID = w_port__axi_addr_cfg_0__S_AXI_BVALID ;
    assign w_port__AXI_Matrix_0__ds3_bvalid = w_net__axi_addr_cfg_0__S_AXI_BVALID ;

    assign w_net__axi_addr_cfg_0__S_AXI_RDATA = w_port__axi_addr_cfg_0__S_AXI_RDATA ;
    assign w_port__AXI_Matrix_0__ds3_rdata = w_net__axi_addr_cfg_0__S_AXI_RDATA ;

    assign w_net__axi_addr_cfg_0__S_AXI_RRESP = w_port__axi_addr_cfg_0__S_AXI_RRESP ;
    assign w_port__AXI_Matrix_0__ds3_rresp = w_net__axi_addr_cfg_0__S_AXI_RRESP ;

    assign w_net__axi_addr_cfg_0__S_AXI_RVALID = w_port__axi_addr_cfg_0__S_AXI_RVALID ;
    assign w_port__AXI_Matrix_0__ds3_rvalid = w_net__axi_addr_cfg_0__S_AXI_RVALID ;

    assign w_net__axi_addr_cfg_0__S_AXI_WREADY = w_port__axi_addr_cfg_0__S_AXI_WREADY ;
    assign w_port__AXI_Matrix_0__ds3_wready = w_net__axi_addr_cfg_0__S_AXI_WREADY ;

    assign w_net__cam_data = cam_data ;
    assign w_port__dvp_to_axis_0__cam_data = w_net__cam_data ;

    assign w_net__cam_href = cam_href ;
    assign w_port__dvp_to_axis_0__cam_href = w_net__cam_href ;

    assign w_net__cam_pclk = cam_pclk ;
    assign w_port__dvp_to_axis_0__cam_pclk = w_net__cam_pclk ;

    assign w_net__cam_vsync = cam_vsync ;
    assign w_port__dvp_to_axis_0__cam_vsync = w_net__cam_vsync ;

    assign w_net__dvp_to_axis_0__m_axis_tdata = w_port__dvp_to_axis_0__m_axis_tdata ;
    assign w_port__VDMA_0__s_axis_s2mm_tdata = w_net__dvp_to_axis_0__m_axis_tdata ;

    assign w_net__dvp_to_axis_0__m_axis_tlast = w_port__dvp_to_axis_0__m_axis_tlast ;
    assign w_port__VDMA_0__s_axis_s2mm_tlast = w_net__dvp_to_axis_0__m_axis_tlast ;

    assign w_net__dvp_to_axis_0__m_axis_tvalid = w_port__dvp_to_axis_0__m_axis_tvalid ;
    assign w_port__VDMA_0__s_axis_s2mm_tvalid = w_net__dvp_to_axis_0__m_axis_tvalid ;

    assign w_net__dvp_to_axis_0__s2mm_fsync = w_port__dvp_to_axis_0__s2mm_fsync ;
    assign w_port__VDMA_0__s2mm_fsync = w_net__dvp_to_axis_0__s2mm_fsync ;

    assign w_net__video_timing_generator_v01_1__s_axi_arready = w_port__video_timing_generator_v01_1__s_axi_arready ;
    assign w_port__AXI_Matrix_0__ds1_arready = w_net__video_timing_generator_v01_1__s_axi_arready ;

    assign w_net__video_timing_generator_v01_1__s_axi_awready = w_port__video_timing_generator_v01_1__s_axi_awready ;
    assign w_port__AXI_Matrix_0__ds1_awready = w_net__video_timing_generator_v01_1__s_axi_awready ;

    assign w_net__video_timing_generator_v01_1__s_axi_bresp = w_port__video_timing_generator_v01_1__s_axi_bresp ;
    assign w_port__AXI_Matrix_0__ds1_bresp = w_net__video_timing_generator_v01_1__s_axi_bresp ;

    assign w_net__video_timing_generator_v01_1__s_axi_bvalid = w_port__video_timing_generator_v01_1__s_axi_bvalid ;
    assign w_port__AXI_Matrix_0__ds1_bvalid = w_net__video_timing_generator_v01_1__s_axi_bvalid ;

    assign w_net__video_timing_generator_v01_1__s_axi_rdata = w_port__video_timing_generator_v01_1__s_axi_rdata ;
    assign w_port__AXI_Matrix_0__ds1_rdata = w_net__video_timing_generator_v01_1__s_axi_rdata ;

    assign w_net__video_timing_generator_v01_1__s_axi_rresp = w_port__video_timing_generator_v01_1__s_axi_rresp ;
    assign w_port__AXI_Matrix_0__ds1_rresp = w_net__video_timing_generator_v01_1__s_axi_rresp ;

    assign w_net__video_timing_generator_v01_1__s_axi_rvalid = w_port__video_timing_generator_v01_1__s_axi_rvalid ;
    assign w_port__AXI_Matrix_0__ds1_rvalid = w_net__video_timing_generator_v01_1__s_axi_rvalid ;

    assign w_net__video_timing_generator_v01_1__s_axi_wready = w_port__video_timing_generator_v01_1__s_axi_wready ;
    assign w_port__AXI_Matrix_0__ds1_wready = w_net__video_timing_generator_v01_1__s_axi_wready ;

    assign w_net__video_timing_generator_v01_1__vtg_active_video = w_port__video_timing_generator_v01_1__vtg_active_video ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vtg_active_video = w_net__video_timing_generator_v01_1__vtg_active_video ;

    assign w_net__video_timing_generator_v01_1__vtg_hblank = w_port__video_timing_generator_v01_1__vtg_hblank ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vtg_hblank = w_net__video_timing_generator_v01_1__vtg_hblank ;

    assign w_net__video_timing_generator_v01_1__vtg_hsync = w_port__video_timing_generator_v01_1__vtg_hsync ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vtg_hsync = w_net__video_timing_generator_v01_1__vtg_hsync ;

    assign w_net__video_timing_generator_v01_1__vtg_pclk = w_port__video_timing_generator_v01_1__vtg_pclk ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_clk = w_net__video_timing_generator_v01_1__vtg_pclk ;
    assign vtg_pclk = w_net__video_timing_generator_v01_1__vtg_pclk ;
    assign vtg_locked = w_net__video_timing_generator_v01_1__vtg_pclk_locked ;

    assign w_net__video_timing_generator_v01_1__vtg_pclk_locked = w_port__video_timing_generator_v01_1__vtg_pclk_locked ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_ce = w_net__video_timing_generator_v01_1__vtg_pclk_locked ;

    assign w_net__video_timing_generator_v01_1__vtg_vblank = w_port__video_timing_generator_v01_1__vtg_vblank ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vtg_vblank = w_net__video_timing_generator_v01_1__vtg_vblank ;

    assign w_net__video_timing_generator_v01_1__vtg_vsync = w_port__video_timing_generator_v01_1__vtg_vsync ;
    assign w_port__AXI4_Stream_to_Video_Out_0__vtg_vsync = w_net__video_timing_generator_v01_1__vtg_vsync ;


















    assign w_net__PLL_0__clk5_out = w_port__PLL_0__clk5_out ;
    assign w_port__video_timing_generator_v01_1__ref_clk = w_net__PLL_0__clk5_out ;

    assign w_net__Constant_0__dout = w_port__Constant_0__dout ;
    assign w_port__Processor_System_Reset_0__aux_rst = w_net__Constant_0__dout ;
    assign w_port__Processor_System_Reset_0__system_rst = w_net__Constant_0__dout ;

    DR1_LOGIC_IOTRIBUF AXI_IIC_ds_i2c_sda_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__AXI_IIC_0__ds_i2c_sda_i)
                                                                , .i(w_port__AXI_IIC_0__ds_i2c_sda_o)
                                                                , .t(w_port__AXI_IIC_0__ds_i2c_sda_t)
                                                                , .io(AXI_IIC_ds_i2c_sda_io) );

    DR1_LOGIC_IOTRIBUF AXI_IIC_ds_i2c_scl_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__AXI_IIC_0__ds_i2c_scl_i)
                                                                , .i(w_port__AXI_IIC_0__ds_i2c_scl_o)
                                                                , .t(w_port__AXI_IIC_0__ds_i2c_scl_t)
                                                                , .io(AXI_IIC_ds_i2c_scl_io) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[0:0])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[0:0])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[0:0])
                                                          , .io(GPIO_pl_gpio_io[0:0]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_1 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[1:1])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[1:1])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[1:1])
                                                          , .io(GPIO_pl_gpio_io[1:1]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_2 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[2:2])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[2:2])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[2:2])
                                                          , .io(GPIO_pl_gpio_io[2:2]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_3 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[3:3])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[3:3])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[3:3])
                                                          , .io(GPIO_pl_gpio_io[3:3]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_4 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[4:4])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[4:4])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[4:4])
                                                          , .io(GPIO_pl_gpio_io[4:4]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_5 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[5:5])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[5:5])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[5:5])
                                                          , .io(GPIO_pl_gpio_io[5:5]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_6 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[6:6])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[6:6])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[6:6])
                                                          , .io(GPIO_pl_gpio_io[6:6]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_7 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[7:7])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[7:7])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[7:7])
                                                          , .io(GPIO_pl_gpio_io[7:7]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_8 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[8:8])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[8:8])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[8:8])
                                                          , .io(GPIO_pl_gpio_io[8:8]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_9 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[9:9])
                                                          , .i(w_port__ARM_Processor_System_0__pl_gpio_out[9:9])
                                                          , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[9:9])
                                                          , .io(GPIO_pl_gpio_io[9:9]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_10 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[10:10])
                                                           , .i(w_port__ARM_Processor_System_0__pl_gpio_out[10:10])
                                                           , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[10:10])
                                                           , .io(GPIO_pl_gpio_io[10:10]) );

    DR1_LOGIC_IOTRIBUF GPIO_pl_gpio_DR1_LOGIC_IOTRIBUF_11 (  .o(w_port__ARM_Processor_System_0__pl_gpio_in[11:11])
                                                           , .i(w_port__ARM_Processor_System_0__pl_gpio_out[11:11])
                                                           , .t(~w_port__ARM_Processor_System_0__pl_gpio_oe[11:11])
                                                           , .io(GPIO_pl_gpio_io[11:11]) );

    DR1_LOGIC_IOTRIBUF I2C0_i2c0_scl_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__ARM_Processor_System_0__i2c0_scl_in)
                                                           , .i(1'b0)
                                                           , .t(~w_port__ARM_Processor_System_0__i2c0_scl_oe)
                                                           , .io(I2C0_i2c0_scl_io) );

    DR1_LOGIC_IOTRIBUF I2C0_i2c0_sda_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__ARM_Processor_System_0__i2c0_sda_in)
                                                           , .i(1'b0)
                                                           , .t(~w_port__ARM_Processor_System_0__i2c0_sda_oe)
                                                           , .io(I2C0_i2c0_sda_io) );

    DR1_LOGIC_IOTRIBUF I2C1_i2c1_scl_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__ARM_Processor_System_0__i2c1_scl_in)
                                                           , .i(1'b0)
                                                           , .t(~w_port__ARM_Processor_System_0__i2c1_scl_oe)
                                                           , .io(I2C1_i2c1_scl_io) );

    DR1_LOGIC_IOTRIBUF I2C1_i2c1_sda_DR1_LOGIC_IOTRIBUF_0 (  .o(w_port__ARM_Processor_System_0__i2c1_sda_in)
                                                           , .i(1'b0)
                                                           , .t(~w_port__ARM_Processor_System_0__i2c1_sda_oe)
                                                           , .io(I2C1_i2c1_sda_io) );

    design_0_ARM_Processor_System_0 design_0_ARM_Processor_System_0_Inst ( 
                                                                            .slave_hp0_axi_araddr(w_port__ARM_Processor_System_0__slave_hp0_axi_araddr)
                                                                          , .slave_hp0_axi_arburst(w_port__ARM_Processor_System_0__slave_hp0_axi_arburst)
                                                                          , .slave_hp0_axi_arcache(w_port__ARM_Processor_System_0__slave_hp0_axi_arcache)
                                                                          , .slave_hp0_axi_arid(6'b0)
                                                                          , .slave_hp0_axi_arlen(w_port__ARM_Processor_System_0__slave_hp0_axi_arlen)
                                                                          , .slave_hp0_axi_arlock(1'b0)
                                                                          , .slave_hp0_axi_arprot(w_port__ARM_Processor_System_0__slave_hp0_axi_arprot)
                                                                          , .slave_hp0_axi_arqos(4'b0)
                                                                          , .slave_hp0_axi_arready(w_port__ARM_Processor_System_0__slave_hp0_axi_arready)
                                                                          , .slave_hp0_axi_arsize(w_port__ARM_Processor_System_0__slave_hp0_axi_arsize)
                                                                          , .slave_hp0_axi_arvalid(w_port__ARM_Processor_System_0__slave_hp0_axi_arvalid)
                                                                          , .slave_hp0_axi_awaddr(33'b0)
                                                                          , .slave_hp0_axi_awburst(2'b0)
                                                                          , .slave_hp0_axi_awcache(4'b0)
                                                                          , .slave_hp0_axi_awid(6'b0)
                                                                          , .slave_hp0_axi_awlen(4'b0)
                                                                          , .slave_hp0_axi_awlock(1'b0)
                                                                          , .slave_hp0_axi_awprot(3'b0)
                                                                          , .slave_hp0_axi_awqos(4'b0)
                                                                          , .slave_hp0_axi_awready()
                                                                          , .slave_hp0_axi_awsize(2'b0)
                                                                          , .slave_hp0_axi_awvalid(1'b0)
                                                                          , .slave_hp0_axi_bid()
                                                                          , .slave_hp0_axi_bready(1'b0)
                                                                          , .slave_hp0_axi_bresp()
                                                                          , .slave_hp0_axi_bvalid()
                                                                          , .slave_hp0_axi_rdata(w_port__ARM_Processor_System_0__slave_hp0_axi_rdata)
                                                                          , .slave_hp0_axi_rid()
                                                                          , .slave_hp0_axi_rlast(w_port__ARM_Processor_System_0__slave_hp0_axi_rlast)
                                                                          , .slave_hp0_axi_rready(w_port__ARM_Processor_System_0__slave_hp0_axi_rready)
                                                                          , .slave_hp0_axi_rresp(w_port__ARM_Processor_System_0__slave_hp0_axi_rresp)
                                                                          , .slave_hp0_axi_rvalid(w_port__ARM_Processor_System_0__slave_hp0_axi_rvalid)
                                                                          , .slave_hp0_axi_wdata(64'b0)
                                                                          , .slave_hp0_axi_wlast(1'b0)
                                                                          , .slave_hp0_axi_wready()
                                                                          , .slave_hp0_axi_wstrb(8'b0)
                                                                          , .slave_hp0_axi_wvalid(1'b0)
                                                                          , .slave_hp1_axi_araddr(33'b0)
                                                                          , .slave_hp1_axi_arburst(2'b0)
                                                                          , .slave_hp1_axi_arcache(4'b0)
                                                                          , .slave_hp1_axi_arid(6'b0)
                                                                          , .slave_hp1_axi_arlen(4'b0)
                                                                          , .slave_hp1_axi_arlock(1'b0)
                                                                          , .slave_hp1_axi_arprot(3'b0)
                                                                          , .slave_hp1_axi_arqos(4'b0)
                                                                          , .slave_hp1_axi_arready()
                                                                          , .slave_hp1_axi_arsize(2'b0)
                                                                          , .slave_hp1_axi_arvalid(1'b0)
                                                                          , .slave_hp1_axi_awaddr(w_port__ARM_Processor_System_0__slave_hp1_axi_awaddr)
                                                                          , .slave_hp1_axi_awburst(w_port__ARM_Processor_System_0__slave_hp1_axi_awburst)
                                                                          , .slave_hp1_axi_awcache(w_port__ARM_Processor_System_0__slave_hp1_axi_awcache)
                                                                          , .slave_hp1_axi_awid(6'b0)
                                                                          , .slave_hp1_axi_awlen(w_port__ARM_Processor_System_0__slave_hp1_axi_awlen)
                                                                          , .slave_hp1_axi_awlock(1'b0)
                                                                          , .slave_hp1_axi_awprot(w_port__ARM_Processor_System_0__slave_hp1_axi_awprot)
                                                                          , .slave_hp1_axi_awqos(4'b0)
                                                                          , .slave_hp1_axi_awready(w_port__ARM_Processor_System_0__slave_hp1_axi_awready)
                                                                          , .slave_hp1_axi_awsize(w_port__ARM_Processor_System_0__slave_hp1_axi_awsize)
                                                                          , .slave_hp1_axi_awvalid(w_port__ARM_Processor_System_0__slave_hp1_axi_awvalid)
                                                                          , .slave_hp1_axi_bid()
                                                                          , .slave_hp1_axi_bready(w_port__ARM_Processor_System_0__slave_hp1_axi_bready)
                                                                          , .slave_hp1_axi_bresp(w_port__ARM_Processor_System_0__slave_hp1_axi_bresp)
                                                                          , .slave_hp1_axi_bvalid(w_port__ARM_Processor_System_0__slave_hp1_axi_bvalid)
                                                                          , .slave_hp1_axi_rdata()
                                                                          , .slave_hp1_axi_rid()
                                                                          , .slave_hp1_axi_rlast()
                                                                          , .slave_hp1_axi_rready(1'b0)
                                                                          , .slave_hp1_axi_rresp()
                                                                          , .slave_hp1_axi_rvalid()
                                                                          , .slave_hp1_axi_wdata(w_port__ARM_Processor_System_0__slave_hp1_axi_wdata)
                                                                          , .slave_hp1_axi_wlast(w_port__ARM_Processor_System_0__slave_hp1_axi_wlast)
                                                                          , .slave_hp1_axi_wready(w_port__ARM_Processor_System_0__slave_hp1_axi_wready)
                                                                          , .slave_hp1_axi_wstrb(w_port__ARM_Processor_System_0__slave_hp1_axi_wstrb)
                                                                          , .slave_hp1_axi_wvalid(w_port__ARM_Processor_System_0__slave_hp1_axi_wvalid)
                                                                          , .slave_hp0_axi_aclk(w_port__ARM_Processor_System_0__slave_hp0_axi_aclk)
                                                                          , .slave_hp1_axi_aclk(w_port__ARM_Processor_System_0__slave_hp1_axi_aclk)
                                                                          , .master_gp0_axi_aclk(w_port__ARM_Processor_System_0__master_gp0_axi_aclk)
                                                                          , .master_gp1_axi_aclk(w_port__ARM_Processor_System_0__master_gp1_axi_aclk)
                                                                          , .f2p_irq(w_port__ARM_Processor_System_0__f2p_irq)
                                                                          , .master_gp0_axi_araddr(w_port__ARM_Processor_System_0__master_gp0_axi_araddr)
                                                                          , .master_gp0_axi_arburst(w_port__ARM_Processor_System_0__master_gp0_axi_arburst)
                                                                          , .master_gp0_axi_arcache(w_port__ARM_Processor_System_0__master_gp0_axi_arcache)
                                                                          , .master_gp0_axi_arid(w_port__ARM_Processor_System_0__master_gp0_axi_arid)
                                                                          , .master_gp0_axi_arlen(w_port__ARM_Processor_System_0__master_gp0_axi_arlen)
                                                                          , .master_gp0_axi_arlock(w_port__ARM_Processor_System_0__master_gp0_axi_arlock)
                                                                          , .master_gp0_axi_arprot(w_port__ARM_Processor_System_0__master_gp0_axi_arprot)
                                                                          , .master_gp0_axi_arready(w_port__ARM_Processor_System_0__master_gp0_axi_arready)
                                                                          , .master_gp0_axi_arsize(w_port__ARM_Processor_System_0__master_gp0_axi_arsize)
                                                                          , .master_gp0_axi_arvalid(w_port__ARM_Processor_System_0__master_gp0_axi_arvalid)
                                                                          , .master_gp0_axi_awaddr(w_port__ARM_Processor_System_0__master_gp0_axi_awaddr)
                                                                          , .master_gp0_axi_awburst(w_port__ARM_Processor_System_0__master_gp0_axi_awburst)
                                                                          , .master_gp0_axi_awcache(w_port__ARM_Processor_System_0__master_gp0_axi_awcache)
                                                                          , .master_gp0_axi_awid(w_port__ARM_Processor_System_0__master_gp0_axi_awid)
                                                                          , .master_gp0_axi_awlen(w_port__ARM_Processor_System_0__master_gp0_axi_awlen)
                                                                          , .master_gp0_axi_awlock(w_port__ARM_Processor_System_0__master_gp0_axi_awlock)
                                                                          , .master_gp0_axi_awprot(w_port__ARM_Processor_System_0__master_gp0_axi_awprot)
                                                                          , .master_gp0_axi_awready(w_port__ARM_Processor_System_0__master_gp0_axi_awready)
                                                                          , .master_gp0_axi_awsize(w_port__ARM_Processor_System_0__master_gp0_axi_awsize)
                                                                          , .master_gp0_axi_awvalid(w_port__ARM_Processor_System_0__master_gp0_axi_awvalid)
                                                                          , .master_gp0_axi_bid(w_port__ARM_Processor_System_0__master_gp0_axi_bid)
                                                                          , .master_gp0_axi_bready(w_port__ARM_Processor_System_0__master_gp0_axi_bready)
                                                                          , .master_gp0_axi_bresp(w_port__ARM_Processor_System_0__master_gp0_axi_bresp)
                                                                          , .master_gp0_axi_bvalid(w_port__ARM_Processor_System_0__master_gp0_axi_bvalid)
                                                                          , .master_gp0_axi_rdata(w_port__ARM_Processor_System_0__master_gp0_axi_rdata)
                                                                          , .master_gp0_axi_rid(w_port__ARM_Processor_System_0__master_gp0_axi_rid)
                                                                          , .master_gp0_axi_rlast(w_port__ARM_Processor_System_0__master_gp0_axi_rlast)
                                                                          , .master_gp0_axi_rready(w_port__ARM_Processor_System_0__master_gp0_axi_rready)
                                                                          , .master_gp0_axi_rresp(w_port__ARM_Processor_System_0__master_gp0_axi_rresp)
                                                                          , .master_gp0_axi_rvalid(w_port__ARM_Processor_System_0__master_gp0_axi_rvalid)
                                                                          , .master_gp0_axi_wdata(w_port__ARM_Processor_System_0__master_gp0_axi_wdata)
                                                                          , .master_gp0_axi_wlast(w_port__ARM_Processor_System_0__master_gp0_axi_wlast)
                                                                          , .master_gp0_axi_wready(w_port__ARM_Processor_System_0__master_gp0_axi_wready)
                                                                          , .master_gp0_axi_wstrb(w_port__ARM_Processor_System_0__master_gp0_axi_wstrb)
                                                                          , .master_gp0_axi_wvalid(w_port__ARM_Processor_System_0__master_gp0_axi_wvalid)
                                                                          , .master_gp1_axi_araddr(w_port__ARM_Processor_System_0__master_gp1_axi_araddr)
                                                                          , .master_gp1_axi_arburst(w_port__ARM_Processor_System_0__master_gp1_axi_arburst)
                                                                          , .master_gp1_axi_arcache(w_port__ARM_Processor_System_0__master_gp1_axi_arcache)
                                                                          , .master_gp1_axi_arid(w_port__ARM_Processor_System_0__master_gp1_axi_arid)
                                                                          , .master_gp1_axi_arlen(w_port__ARM_Processor_System_0__master_gp1_axi_arlen)
                                                                          , .master_gp1_axi_arlock(w_port__ARM_Processor_System_0__master_gp1_axi_arlock)
                                                                          , .master_gp1_axi_arprot(w_port__ARM_Processor_System_0__master_gp1_axi_arprot)
                                                                          , .master_gp1_axi_arready(w_port__ARM_Processor_System_0__master_gp1_axi_arready)
                                                                          , .master_gp1_axi_arsize(w_port__ARM_Processor_System_0__master_gp1_axi_arsize)
                                                                          , .master_gp1_axi_arvalid(w_port__ARM_Processor_System_0__master_gp1_axi_arvalid)
                                                                          , .master_gp1_axi_awaddr(w_port__ARM_Processor_System_0__master_gp1_axi_awaddr)
                                                                          , .master_gp1_axi_awburst(w_port__ARM_Processor_System_0__master_gp1_axi_awburst)
                                                                          , .master_gp1_axi_awcache(w_port__ARM_Processor_System_0__master_gp1_axi_awcache)
                                                                          , .master_gp1_axi_awid(w_port__ARM_Processor_System_0__master_gp1_axi_awid)
                                                                          , .master_gp1_axi_awlen(w_port__ARM_Processor_System_0__master_gp1_axi_awlen)
                                                                          , .master_gp1_axi_awlock(w_port__ARM_Processor_System_0__master_gp1_axi_awlock)
                                                                          , .master_gp1_axi_awprot(w_port__ARM_Processor_System_0__master_gp1_axi_awprot)
                                                                          , .master_gp1_axi_awready(w_port__ARM_Processor_System_0__master_gp1_axi_awready)
                                                                          , .master_gp1_axi_awsize(w_port__ARM_Processor_System_0__master_gp1_axi_awsize)
                                                                          , .master_gp1_axi_awvalid(w_port__ARM_Processor_System_0__master_gp1_axi_awvalid)
                                                                          , .master_gp1_axi_bid(w_port__ARM_Processor_System_0__master_gp1_axi_bid)
                                                                          , .master_gp1_axi_bready(w_port__ARM_Processor_System_0__master_gp1_axi_bready)
                                                                          , .master_gp1_axi_bresp(w_port__ARM_Processor_System_0__master_gp1_axi_bresp)
                                                                          , .master_gp1_axi_bvalid(w_port__ARM_Processor_System_0__master_gp1_axi_bvalid)
                                                                          , .master_gp1_axi_rdata(w_port__ARM_Processor_System_0__master_gp1_axi_rdata)
                                                                          , .master_gp1_axi_rid(w_port__ARM_Processor_System_0__master_gp1_axi_rid)
                                                                          , .master_gp1_axi_rlast(w_port__ARM_Processor_System_0__master_gp1_axi_rlast)
                                                                          , .master_gp1_axi_rready(w_port__ARM_Processor_System_0__master_gp1_axi_rready)
                                                                          , .master_gp1_axi_rresp(w_port__ARM_Processor_System_0__master_gp1_axi_rresp)
                                                                          , .master_gp1_axi_rvalid(w_port__ARM_Processor_System_0__master_gp1_axi_rvalid)
                                                                          , .master_gp1_axi_wdata(w_port__ARM_Processor_System_0__master_gp1_axi_wdata)
                                                                          , .master_gp1_axi_wlast(w_port__ARM_Processor_System_0__master_gp1_axi_wlast)
                                                                          , .master_gp1_axi_wready(w_port__ARM_Processor_System_0__master_gp1_axi_wready)
                                                                          , .master_gp1_axi_wstrb(w_port__ARM_Processor_System_0__master_gp1_axi_wstrb)
                                                                          , .master_gp1_axi_wvalid(w_port__ARM_Processor_System_0__master_gp1_axi_wvalid)
                                                                          , .pl_gpio_in(w_port__ARM_Processor_System_0__pl_gpio_in)
                                                                          , .pl_gpio_oe(w_port__ARM_Processor_System_0__pl_gpio_oe)
                                                                          , .pl_gpio_out(w_port__ARM_Processor_System_0__pl_gpio_out)
                                                                          , .uart1_rx_in(w_port__ARM_Processor_System_0__uart1_rx_in)
                                                                          , .uart1_tx_out(w_port__ARM_Processor_System_0__uart1_tx_out)
                                                                          , .i2c0_scl_in(w_port__ARM_Processor_System_0__i2c0_scl_in)
                                                                          , .i2c0_scl_oe(w_port__ARM_Processor_System_0__i2c0_scl_oe)
                                                                          , .i2c0_sda_in(w_port__ARM_Processor_System_0__i2c0_sda_in)
                                                                          , .i2c0_sda_oe(w_port__ARM_Processor_System_0__i2c0_sda_oe)
                                                                          , .i2c1_scl_in(w_port__ARM_Processor_System_0__i2c1_scl_in)
                                                                          , .i2c1_scl_oe(w_port__ARM_Processor_System_0__i2c1_scl_oe)
                                                                          , .i2c1_sda_in(w_port__ARM_Processor_System_0__i2c1_sda_in)
                                                                          , .i2c1_sda_oe(w_port__ARM_Processor_System_0__i2c1_sda_oe)
                                                                          , .p2f_rst0_n(w_port__ARM_Processor_System_0__p2f_rst0_n)
                                                                          , .p2f_clk0(w_port__ARM_Processor_System_0__p2f_clk0) );

    design_0_PLL_0 design_0_PLL_0_Inst ( 
                                          .refclk(w_port__PLL_0__refclk)
                                        , .clk0_out(w_port__PLL_0__clk0_out)
                                        , .clk1_out(w_port__PLL_0__clk1_out)
                                        , .clk2_out(w_port__PLL_0__clk2_out)
                                        , .clk3_out(w_port__PLL_0__clk3_out)
                                        , .clk4_out(w_port__PLL_0__clk4_out)
                                        , .clk5_out(w_port__PLL_0__clk5_out)
                                        , .lock(w_port__PLL_0__lock) );

    design_0_Processor_System_Reset_0 design_0_Processor_System_Reset_0_Inst ( 
                                                                                .clk(w_port__Processor_System_Reset_0__clk)
                                                                              , .external_reset(w_port__Processor_System_Reset_0__external_reset)
                                                                              , .aux_rst(w_port__Processor_System_Reset_0__aux_rst)
                                                                              , .system_rst(w_port__Processor_System_Reset_0__system_rst)
                                                                              , .pll_locked(w_port__Processor_System_Reset_0__pll_locked)
                                                                              , .soc_reset()
                                                                              , .bus_reset()
                                                                              , .peripheral_reset()
                                                                              , .interconnect_aresetn()
                                                                              , .peripheral_aresetn(w_port__Processor_System_Reset_0__peripheral_aresetn) );

    design_0_AXI_Matrix_0 design_0_AXI_Matrix_0_Inst ( 
                                                        .us0_araddr(w_port__AXI_Matrix_0__us0_araddr)
                                                      , .us0_arprot(w_port__AXI_Matrix_0__us0_arprot)
                                                      , .us0_arready(w_port__AXI_Matrix_0__us0_arready)
                                                      , .us0_arvalid(w_port__AXI_Matrix_0__us0_arvalid)
                                                      , .us0_awaddr(w_port__AXI_Matrix_0__us0_awaddr)
                                                      , .us0_awprot(w_port__AXI_Matrix_0__us0_awprot)
                                                      , .us0_awready(w_port__AXI_Matrix_0__us0_awready)
                                                      , .us0_awvalid(w_port__AXI_Matrix_0__us0_awvalid)
                                                      , .us0_bready(w_port__AXI_Matrix_0__us0_bready)
                                                      , .us0_bresp(w_port__AXI_Matrix_0__us0_bresp)
                                                      , .us0_bvalid(w_port__AXI_Matrix_0__us0_bvalid)
                                                      , .us0_rdata(w_port__AXI_Matrix_0__us0_rdata)
                                                      , .us0_rready(w_port__AXI_Matrix_0__us0_rready)
                                                      , .us0_rresp(w_port__AXI_Matrix_0__us0_rresp)
                                                      , .us0_rvalid(w_port__AXI_Matrix_0__us0_rvalid)
                                                      , .us0_wdata(w_port__AXI_Matrix_0__us0_wdata)
                                                      , .us0_wready(w_port__AXI_Matrix_0__us0_wready)
                                                      , .us0_wstrb(w_port__AXI_Matrix_0__us0_wstrb)
                                                      , .us0_wvalid(w_port__AXI_Matrix_0__us0_wvalid)
                                                      , .aclk(w_port__AXI_Matrix_0__aclk)
                                                      , .aresetn(w_port__AXI_Matrix_0__aresetn)
                                                      , .ds0_araddr(w_port__AXI_Matrix_0__ds0_araddr)
                                                      , .ds0_arprot()
                                                      , .ds0_arready(w_port__AXI_Matrix_0__ds0_arready)
                                                      , .ds0_arvalid(w_port__AXI_Matrix_0__ds0_arvalid)
                                                      , .ds0_awaddr(w_port__AXI_Matrix_0__ds0_awaddr)
                                                      , .ds0_awprot()
                                                      , .ds0_awready(w_port__AXI_Matrix_0__ds0_awready)
                                                      , .ds0_awvalid(w_port__AXI_Matrix_0__ds0_awvalid)
                                                      , .ds0_bready(w_port__AXI_Matrix_0__ds0_bready)
                                                      , .ds0_bresp(w_port__AXI_Matrix_0__ds0_bresp)
                                                      , .ds0_bvalid(w_port__AXI_Matrix_0__ds0_bvalid)
                                                      , .ds0_rdata(w_port__AXI_Matrix_0__ds0_rdata)
                                                      , .ds0_rready(w_port__AXI_Matrix_0__ds0_rready)
                                                      , .ds0_rresp(w_port__AXI_Matrix_0__ds0_rresp)
                                                      , .ds0_rvalid(w_port__AXI_Matrix_0__ds0_rvalid)
                                                      , .ds0_wdata(w_port__AXI_Matrix_0__ds0_wdata)
                                                      , .ds0_wready(w_port__AXI_Matrix_0__ds0_wready)
                                                      , .ds0_wstrb(w_port__AXI_Matrix_0__ds0_wstrb)
                                                      , .ds0_wvalid(w_port__AXI_Matrix_0__ds0_wvalid)
                                                      , .ds1_araddr(w_port__AXI_Matrix_0__ds1_araddr)
                                                      , .ds1_arprot()
                                                      , .ds1_arready(w_port__AXI_Matrix_0__ds1_arready)
                                                      , .ds1_arvalid(w_port__AXI_Matrix_0__ds1_arvalid)
                                                      , .ds1_awaddr(w_port__AXI_Matrix_0__ds1_awaddr)
                                                      , .ds1_awprot()
                                                      , .ds1_awready(w_port__AXI_Matrix_0__ds1_awready)
                                                      , .ds1_awvalid(w_port__AXI_Matrix_0__ds1_awvalid)
                                                      , .ds1_bready(w_port__AXI_Matrix_0__ds1_bready)
                                                      , .ds1_bresp(w_port__AXI_Matrix_0__ds1_bresp)
                                                      , .ds1_bvalid(w_port__AXI_Matrix_0__ds1_bvalid)
                                                      , .ds1_rdata(w_port__AXI_Matrix_0__ds1_rdata)
                                                      , .ds1_rready(w_port__AXI_Matrix_0__ds1_rready)
                                                      , .ds1_rresp(w_port__AXI_Matrix_0__ds1_rresp)
                                                      , .ds1_rvalid(w_port__AXI_Matrix_0__ds1_rvalid)
                                                      , .ds1_wdata(w_port__AXI_Matrix_0__ds1_wdata)
                                                      , .ds1_wready(w_port__AXI_Matrix_0__ds1_wready)
                                                      , .ds1_wstrb(w_port__AXI_Matrix_0__ds1_wstrb)
                                                      , .ds1_wvalid(w_port__AXI_Matrix_0__ds1_wvalid)
                                                      , .ds2_araddr(w_port__AXI_Matrix_0__ds2_araddr)
                                                      , .ds2_arprot()
                                                      , .ds2_arready(w_port__AXI_Matrix_0__ds2_arready)
                                                      , .ds2_arvalid(w_port__AXI_Matrix_0__ds2_arvalid)
                                                      , .ds2_awaddr(w_port__AXI_Matrix_0__ds2_awaddr)
                                                      , .ds2_awprot()
                                                      , .ds2_awready(w_port__AXI_Matrix_0__ds2_awready)
                                                      , .ds2_awvalid(w_port__AXI_Matrix_0__ds2_awvalid)
                                                      , .ds2_bready(w_port__AXI_Matrix_0__ds2_bready)
                                                      , .ds2_bresp(w_port__AXI_Matrix_0__ds2_bresp)
                                                      , .ds2_bvalid(w_port__AXI_Matrix_0__ds2_bvalid)
                                                      , .ds2_rdata(w_port__AXI_Matrix_0__ds2_rdata)
                                                      , .ds2_rready(w_port__AXI_Matrix_0__ds2_rready)
                                                      , .ds2_rresp(w_port__AXI_Matrix_0__ds2_rresp)
                                                      , .ds2_rvalid(w_port__AXI_Matrix_0__ds2_rvalid)
                                                      , .ds2_wdata(w_port__AXI_Matrix_0__ds2_wdata)
                                                      , .ds2_wready(w_port__AXI_Matrix_0__ds2_wready)
                                                      , .ds2_wstrb()
                                                      , .ds2_wvalid(w_port__AXI_Matrix_0__ds2_wvalid)
                                                      , .ds3_araddr(w_port__AXI_Matrix_0__ds3_araddr)
                                                      , .ds3_arprot(w_port__AXI_Matrix_0__ds3_arprot)
                                                      , .ds3_arready(w_port__AXI_Matrix_0__ds3_arready)
                                                      , .ds3_arvalid(w_port__AXI_Matrix_0__ds3_arvalid)
                                                      , .ds3_awaddr(w_port__AXI_Matrix_0__ds3_awaddr)
                                                      , .ds3_awprot(w_port__AXI_Matrix_0__ds3_awprot)
                                                      , .ds3_awready(w_port__AXI_Matrix_0__ds3_awready)
                                                      , .ds3_awvalid(w_port__AXI_Matrix_0__ds3_awvalid)
                                                      , .ds3_bready(w_port__AXI_Matrix_0__ds3_bready)
                                                      , .ds3_bresp(w_port__AXI_Matrix_0__ds3_bresp)
                                                      , .ds3_bvalid(w_port__AXI_Matrix_0__ds3_bvalid)
                                                      , .ds3_rdata(w_port__AXI_Matrix_0__ds3_rdata)
                                                      , .ds3_rready(w_port__AXI_Matrix_0__ds3_rready)
                                                      , .ds3_rresp(w_port__AXI_Matrix_0__ds3_rresp)
                                                      , .ds3_rvalid(w_port__AXI_Matrix_0__ds3_rvalid)
                                                      , .ds3_wdata(w_port__AXI_Matrix_0__ds3_wdata)
                                                      , .ds3_wready(w_port__AXI_Matrix_0__ds3_wready)
                                                      , .ds3_wstrb(w_port__AXI_Matrix_0__ds3_wstrb)
                                                      , .ds3_wvalid(w_port__AXI_Matrix_0__ds3_wvalid) );

    design_0_VDMA_0 design_0_VDMA_0_Inst ( 
                                            .axi_lite_awvalid(w_port__VDMA_0__axi_lite_awvalid)
                                          , .axi_lite_awready(w_port__VDMA_0__axi_lite_awready)
                                          , .axi_lite_awaddr(w_port__VDMA_0__axi_lite_awaddr)
                                          , .axi_lite_wvalid(w_port__VDMA_0__axi_lite_wvalid)
                                          , .axi_lite_wready(w_port__VDMA_0__axi_lite_wready)
                                          , .axi_lite_wdata(w_port__VDMA_0__axi_lite_wdata)
                                          , .axi_lite_bresp(w_port__VDMA_0__axi_lite_bresp)
                                          , .axi_lite_bvalid(w_port__VDMA_0__axi_lite_bvalid)
                                          , .axi_lite_bready(w_port__VDMA_0__axi_lite_bready)
                                          , .axi_lite_arvalid(w_port__VDMA_0__axi_lite_arvalid)
                                          , .axi_lite_arready(w_port__VDMA_0__axi_lite_arready)
                                          , .axi_lite_araddr(w_port__VDMA_0__axi_lite_araddr)
                                          , .axi_lite_rvalid(w_port__VDMA_0__axi_lite_rvalid)
                                          , .axi_lite_rready(w_port__VDMA_0__axi_lite_rready)
                                          , .axi_lite_rdata(w_port__VDMA_0__axi_lite_rdata)
                                          , .axi_lite_rresp(w_port__VDMA_0__axi_lite_rresp)
                                          , .s_axis_s2mm_tdata(w_port__VDMA_0__s_axis_s2mm_tdata)
                                          , .s_axis_s2mm_tkeep(8'b11111111)
                                          , .s_axis_s2mm_tuser(1'b0)
                                          , .s_axis_s2mm_tvalid(w_port__VDMA_0__s_axis_s2mm_tvalid)
                                          , .s_axis_s2mm_tready(w_port__VDMA_0__s_axis_s2mm_tready)
                                          , .s_axis_s2mm_tlast(w_port__VDMA_0__s_axis_s2mm_tlast)
                                          , .s_axi_lite_aclk(w_port__VDMA_0__s_axi_lite_aclk)
                                          , .m_axi_mm2s_aclk(w_port__VDMA_0__m_axi_mm2s_aclk)
                                          , .m_axis_mm2s_aclk(w_port__VDMA_0__m_axis_mm2s_aclk)
                                          , .m_axi_s2mm_aclk(w_port__VDMA_0__m_axi_s2mm_aclk)
                                          , .s_axis_s2mm_aclk(w_port__VDMA_0__s_axis_s2mm_aclk)
                                          , .resetn(w_port__VDMA_0__resetn)
                                          , .mm2s_fsync(1'b0)
                                          , .s2mm_fsync(w_port__VDMA_0__s2mm_fsync)
                                          , .m_axi_mm2s_araddr(w_port__VDMA_0__m_axi_mm2s_araddr)
                                          , .m_axi_mm2s_arlen(w_port__VDMA_0__m_axi_mm2s_arlen)
                                          , .m_axi_mm2s_arsize(w_port__VDMA_0__m_axi_mm2s_arsize)
                                          , .m_axi_mm2s_arburst(w_port__VDMA_0__m_axi_mm2s_arburst)
                                          , .m_axi_mm2s_arprot(w_port__VDMA_0__m_axi_mm2s_arprot)
                                          , .m_axi_mm2s_arcache(w_port__VDMA_0__m_axi_mm2s_arcache)
                                          , .m_axi_mm2s_arvalid(w_port__VDMA_0__m_axi_mm2s_arvalid)
                                          , .m_axi_mm2s_arready(w_port__VDMA_0__m_axi_mm2s_arready)
                                          , .m_axi_mm2s_rdata(w_port__VDMA_0__m_axi_mm2s_rdata)
                                          , .m_axi_mm2s_rresp(w_port__VDMA_0__m_axi_mm2s_rresp)
                                          , .m_axi_mm2s_rlast(w_port__VDMA_0__m_axi_mm2s_rlast)
                                          , .m_axi_mm2s_rvalid(w_port__VDMA_0__m_axi_mm2s_rvalid)
                                          , .m_axi_mm2s_rready(w_port__VDMA_0__m_axi_mm2s_rready)
                                          , .m_axi_s2mm_awaddr(w_port__VDMA_0__m_axi_s2mm_awaddr)
                                          , .m_axi_s2mm_awlen(w_port__VDMA_0__m_axi_s2mm_awlen)
                                          , .m_axi_s2mm_awsize(w_port__VDMA_0__m_axi_s2mm_awsize)
                                          , .m_axi_s2mm_awburst(w_port__VDMA_0__m_axi_s2mm_awburst)
                                          , .m_axi_s2mm_awprot(w_port__VDMA_0__m_axi_s2mm_awprot)
                                          , .m_axi_s2mm_awcache(w_port__VDMA_0__m_axi_s2mm_awcache)
                                          , .m_axi_s2mm_awvalid(w_port__VDMA_0__m_axi_s2mm_awvalid)
                                          , .m_axi_s2mm_awready(w_port__VDMA_0__m_axi_s2mm_awready)
                                          , .m_axi_s2mm_wdata(w_port__VDMA_0__m_axi_s2mm_wdata)
                                          , .m_axi_s2mm_wstrb(w_port__VDMA_0__m_axi_s2mm_wstrb)
                                          , .m_axi_s2mm_wlast(w_port__VDMA_0__m_axi_s2mm_wlast)
                                          , .m_axi_s2mm_wvalid(w_port__VDMA_0__m_axi_s2mm_wvalid)
                                          , .m_axi_s2mm_wready(w_port__VDMA_0__m_axi_s2mm_wready)
                                          , .m_axi_s2mm_bresp(w_port__VDMA_0__m_axi_s2mm_bresp)
                                          , .m_axi_s2mm_bvalid(w_port__VDMA_0__m_axi_s2mm_bvalid)
                                          , .m_axi_s2mm_bready(w_port__VDMA_0__m_axi_s2mm_bready)
                                          , .m_axis_mm2s_tdata(w_port__VDMA_0__m_axis_mm2s_tdata)
                                          , .m_axis_mm2s_tkeep()
                                          , .m_axis_mm2s_tuser(w_port__VDMA_0__m_axis_mm2s_tuser)
                                          , .m_axis_mm2s_tvalid(w_port__VDMA_0__m_axis_mm2s_tvalid)
                                          , .m_axis_mm2s_tready(w_port__VDMA_0__m_axis_mm2s_tready)
                                          , .m_axis_mm2s_tlast(w_port__VDMA_0__m_axis_mm2s_tlast)
                                          , .mm2s_frame_ptr_out()
                                          , .s2mm_frame_ptr_out()
                                          , .mm2s_introut(w_port__VDMA_0__mm2s_introut)
                                          , .s2mm_introut(w_port__VDMA_0__s2mm_introut) );

    design_0_Concat_0 design_0_Concat_0_Inst ( 
                                                .In0(w_port__Concat_0__In0)
                                              , .In1(w_port__Concat_0__In1)
                                              , .In2(1'b0)
                                              , .In3(13'b0)
                                              , .Dout(w_port__Concat_0__Dout) );

    design_0_AXI4_Stream_to_Video_Out_0 design_0_AXI4_Stream_to_Video_Out_0_Inst ( 
                                                                                    .s_axis_video_tdata(w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tdata)
                                                                                  , .s_axis_video_tvalid(w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tvalid)
                                                                                  , .s_axis_video_tready(w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tready)
                                                                                  , .s_axis_video_tuser(w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tuser)
                                                                                  , .s_axis_video_tlast(w_port__AXI4_Stream_to_Video_Out_0__s_axis_video_tlast)
                                                                                  , .aclk(w_port__AXI4_Stream_to_Video_Out_0__aclk)
                                                                                  , .aclken(w_port__AXI4_Stream_to_Video_Out_0__aclken)
                                                                                  , .aresetn(w_port__AXI4_Stream_to_Video_Out_0__aresetn)
                                                                                  , .fid(1'b0)
                                                                                  , .vid_io_out_clk(w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_clk)
                                                                                  , .vid_io_out_reset(1'b0)
                                                                                  , .vid_io_out_ce(w_port__AXI4_Stream_to_Video_Out_0__vid_io_out_ce)
                                                                                  , .vtg_vsync(w_port__AXI4_Stream_to_Video_Out_0__vtg_vsync)
                                                                                  , .vtg_hsync(w_port__AXI4_Stream_to_Video_Out_0__vtg_hsync)
                                                                                  , .vtg_vblank(w_port__AXI4_Stream_to_Video_Out_0__vtg_vblank)
                                                                                  , .vtg_hblank(w_port__AXI4_Stream_to_Video_Out_0__vtg_hblank)
                                                                                  , .vtg_active_video(w_port__AXI4_Stream_to_Video_Out_0__vtg_active_video)
                                                                                  , .vtg_field_id(1'b0)
                                                                                  , .vid_active_video(w_port__AXI4_Stream_to_Video_Out_0__vid_active_video)
                                                                                  , .vid_vsync(w_port__AXI4_Stream_to_Video_Out_0__vid_vsync)
                                                                                  , .vid_hsync(w_port__AXI4_Stream_to_Video_Out_0__vid_hsync)
                                                                                  , .vid_vblank()
                                                                                  , .vid_hblank()
                                                                                  , .vid_field_id()
                                                                                  , .vid_data(w_port__AXI4_Stream_to_Video_Out_0__vid_data)
                                                                                  , .vtg_ce(w_port__AXI4_Stream_to_Video_Out_0__vtg_ce)
                                                                                  , .locked()
                                                                                  , .overflow()
                                                                                  , .underflow()
                                                                                  , .fifo_read_level()
                                                                                  , .status(w_port__AXI4_Stream_to_Video_Out_0__status)
                                                                                  , .sof_state_out() );

    design_0_video_timing_generator_v01_1 design_0_video_timing_generator_v01_1_Inst ( 
                                                                                        .s_axi_awaddr(w_port__video_timing_generator_v01_1__s_axi_awaddr)
                                                                                      , .s_axi_awvalid(w_port__video_timing_generator_v01_1__s_axi_awvalid)
                                                                                      , .s_axi_awready(w_port__video_timing_generator_v01_1__s_axi_awready)
                                                                                      , .s_axi_wdata(w_port__video_timing_generator_v01_1__s_axi_wdata)
                                                                                      , .s_axi_wstrb(w_port__video_timing_generator_v01_1__s_axi_wstrb)
                                                                                      , .s_axi_wvalid(w_port__video_timing_generator_v01_1__s_axi_wvalid)
                                                                                      , .s_axi_wready(w_port__video_timing_generator_v01_1__s_axi_wready)
                                                                                      , .s_axi_bresp(w_port__video_timing_generator_v01_1__s_axi_bresp)
                                                                                      , .s_axi_bvalid(w_port__video_timing_generator_v01_1__s_axi_bvalid)
                                                                                      , .s_axi_bready(w_port__video_timing_generator_v01_1__s_axi_bready)
                                                                                      , .s_axi_araddr(w_port__video_timing_generator_v01_1__s_axi_araddr)
                                                                                      , .s_axi_arvalid(w_port__video_timing_generator_v01_1__s_axi_arvalid)
                                                                                      , .s_axi_arready(w_port__video_timing_generator_v01_1__s_axi_arready)
                                                                                      , .s_axi_rdata(w_port__video_timing_generator_v01_1__s_axi_rdata)
                                                                                      , .s_axi_rresp(w_port__video_timing_generator_v01_1__s_axi_rresp)
                                                                                      , .s_axi_rvalid(w_port__video_timing_generator_v01_1__s_axi_rvalid)
                                                                                      , .s_axi_rready(w_port__video_timing_generator_v01_1__s_axi_rready)
                                                                                      , .aclk(w_port__video_timing_generator_v01_1__aclk)
                                                                                      , .arst_n(w_port__video_timing_generator_v01_1__arst_n)
                                                                                      , .ref_clk(w_port__video_timing_generator_v01_1__ref_clk)
                                                                                      , .vtg_ce(w_port__video_timing_generator_v01_1__vtg_ce)
                                                                                      , .vtg_pclk_locked(w_port__video_timing_generator_v01_1__vtg_pclk_locked)
                                                                                      , .vtg_pclk(w_port__video_timing_generator_v01_1__vtg_pclk)
                                                                                      , .vtg_hsync(w_port__video_timing_generator_v01_1__vtg_hsync)
                                                                                      , .vtg_vsync(w_port__video_timing_generator_v01_1__vtg_vsync)
                                                                                      , .vtg_hblank(w_port__video_timing_generator_v01_1__vtg_hblank)
                                                                                      , .vtg_vblank(w_port__video_timing_generator_v01_1__vtg_vblank)
                                                                                      , .vtg_active_video(w_port__video_timing_generator_v01_1__vtg_active_video)
    , .vtg_sclk(vtg_sclk)
    , .vtg_timing(vtg_timing)
    , .vtg_ctrl(vtg_ctrl) );

    design_0_AXI_Protocol_Converter_0 design_0_AXI_Protocol_Converter_0_Inst ( 
                                                                                .us_axi_awid(w_port__AXI_Protocol_Converter_0__us_axi_awid)
                                                                              , .us_axi_awaddr(w_port__AXI_Protocol_Converter_0__us_axi_awaddr)
                                                                              , .us_axi_awlen(w_port__AXI_Protocol_Converter_0__us_axi_awlen)
                                                                              , .us_axi_awsize(w_port__AXI_Protocol_Converter_0__us_axi_awsize)
                                                                              , .us_axi_awburst(w_port__AXI_Protocol_Converter_0__us_axi_awburst)
                                                                              , .us_axi_awlock(w_port__AXI_Protocol_Converter_0__us_axi_awlock)
                                                                              , .us_axi_awcache(w_port__AXI_Protocol_Converter_0__us_axi_awcache)
                                                                              , .us_axi_awprot(w_port__AXI_Protocol_Converter_0__us_axi_awprot)
                                                                              , .us_axi_awqos(4'b0)
                                                                              , .us_axi_awvalid(w_port__AXI_Protocol_Converter_0__us_axi_awvalid)
                                                                              , .us_axi_awready(w_port__AXI_Protocol_Converter_0__us_axi_awready)
                                                                              , .us_axi_wdata(w_port__AXI_Protocol_Converter_0__us_axi_wdata)
                                                                              , .us_axi_wstrb(w_port__AXI_Protocol_Converter_0__us_axi_wstrb)
                                                                              , .us_axi_wlast(w_port__AXI_Protocol_Converter_0__us_axi_wlast)
                                                                              , .us_axi_wvalid(w_port__AXI_Protocol_Converter_0__us_axi_wvalid)
                                                                              , .us_axi_wready(w_port__AXI_Protocol_Converter_0__us_axi_wready)
                                                                              , .us_axi_bid(w_port__AXI_Protocol_Converter_0__us_axi_bid)
                                                                              , .us_axi_bresp(w_port__AXI_Protocol_Converter_0__us_axi_bresp)
                                                                              , .us_axi_bvalid(w_port__AXI_Protocol_Converter_0__us_axi_bvalid)
                                                                              , .us_axi_bready(w_port__AXI_Protocol_Converter_0__us_axi_bready)
                                                                              , .us_axi_arid(w_port__AXI_Protocol_Converter_0__us_axi_arid)
                                                                              , .us_axi_araddr(w_port__AXI_Protocol_Converter_0__us_axi_araddr)
                                                                              , .us_axi_arlen(w_port__AXI_Protocol_Converter_0__us_axi_arlen)
                                                                              , .us_axi_arsize(w_port__AXI_Protocol_Converter_0__us_axi_arsize)
                                                                              , .us_axi_arburst(w_port__AXI_Protocol_Converter_0__us_axi_arburst)
                                                                              , .us_axi_arlock(w_port__AXI_Protocol_Converter_0__us_axi_arlock)
                                                                              , .us_axi_arcache(w_port__AXI_Protocol_Converter_0__us_axi_arcache)
                                                                              , .us_axi_arprot(w_port__AXI_Protocol_Converter_0__us_axi_arprot)
                                                                              , .us_axi_arqos(4'b0)
                                                                              , .us_axi_arvalid(w_port__AXI_Protocol_Converter_0__us_axi_arvalid)
                                                                              , .us_axi_arready(w_port__AXI_Protocol_Converter_0__us_axi_arready)
                                                                              , .us_axi_rid(w_port__AXI_Protocol_Converter_0__us_axi_rid)
                                                                              , .us_axi_rdata(w_port__AXI_Protocol_Converter_0__us_axi_rdata)
                                                                              , .us_axi_rresp(w_port__AXI_Protocol_Converter_0__us_axi_rresp)
                                                                              , .us_axi_rlast(w_port__AXI_Protocol_Converter_0__us_axi_rlast)
                                                                              , .us_axi_rvalid(w_port__AXI_Protocol_Converter_0__us_axi_rvalid)
                                                                              , .us_axi_rready(w_port__AXI_Protocol_Converter_0__us_axi_rready)
                                                                              , .aclk(w_port__AXI_Protocol_Converter_0__aclk)
                                                                              , .aresetn(w_port__AXI_Protocol_Converter_0__aresetn)
                                                                              , .ds_axi_awaddr(w_port__AXI_Protocol_Converter_0__ds_axi_awaddr)
                                                                              , .ds_axi_awprot(w_port__AXI_Protocol_Converter_0__ds_axi_awprot)
                                                                              , .ds_axi_awvalid(w_port__AXI_Protocol_Converter_0__ds_axi_awvalid)
                                                                              , .ds_axi_awready(w_port__AXI_Protocol_Converter_0__ds_axi_awready)
                                                                              , .ds_axi_wdata(w_port__AXI_Protocol_Converter_0__ds_axi_wdata)
                                                                              , .ds_axi_wstrb(w_port__AXI_Protocol_Converter_0__ds_axi_wstrb)
                                                                              , .ds_axi_wvalid(w_port__AXI_Protocol_Converter_0__ds_axi_wvalid)
                                                                              , .ds_axi_wready(w_port__AXI_Protocol_Converter_0__ds_axi_wready)
                                                                              , .ds_axi_bresp(w_port__AXI_Protocol_Converter_0__ds_axi_bresp)
                                                                              , .ds_axi_bvalid(w_port__AXI_Protocol_Converter_0__ds_axi_bvalid)
                                                                              , .ds_axi_bready(w_port__AXI_Protocol_Converter_0__ds_axi_bready)
                                                                              , .ds_axi_araddr(w_port__AXI_Protocol_Converter_0__ds_axi_araddr)
                                                                              , .ds_axi_arprot(w_port__AXI_Protocol_Converter_0__ds_axi_arprot)
                                                                              , .ds_axi_arvalid(w_port__AXI_Protocol_Converter_0__ds_axi_arvalid)
                                                                              , .ds_axi_arready(w_port__AXI_Protocol_Converter_0__ds_axi_arready)
                                                                              , .ds_axi_rdata(w_port__AXI_Protocol_Converter_0__ds_axi_rdata)
                                                                              , .ds_axi_rresp(w_port__AXI_Protocol_Converter_0__ds_axi_rresp)
                                                                              , .ds_axi_rvalid(w_port__AXI_Protocol_Converter_0__ds_axi_rvalid)
                                                                              , .ds_axi_rready(w_port__AXI_Protocol_Converter_0__ds_axi_rready) );

    design_0_AXI_GPIO_0 design_0_AXI_GPIO_0_Inst ( 
                                                    .s_axi_awaddr(w_port__AXI_GPIO_0__s_axi_awaddr)
                                                  , .s_axi_awvalid(w_port__AXI_GPIO_0__s_axi_awvalid)
                                                  , .s_axi_awready(w_port__AXI_GPIO_0__s_axi_awready)
                                                  , .s_axi_wdata(w_port__AXI_GPIO_0__s_axi_wdata)
                                                  , .s_axi_wstrb(w_port__AXI_GPIO_0__s_axi_wstrb)
                                                  , .s_axi_wvalid(w_port__AXI_GPIO_0__s_axi_wvalid)
                                                  , .s_axi_wready(w_port__AXI_GPIO_0__s_axi_wready)
                                                  , .s_axi_bresp(w_port__AXI_GPIO_0__s_axi_bresp)
                                                  , .s_axi_bvalid(w_port__AXI_GPIO_0__s_axi_bvalid)
                                                  , .s_axi_bready(w_port__AXI_GPIO_0__s_axi_bready)
                                                  , .s_axi_araddr(w_port__AXI_GPIO_0__s_axi_araddr)
                                                  , .s_axi_arvalid(w_port__AXI_GPIO_0__s_axi_arvalid)
                                                  , .s_axi_arready(w_port__AXI_GPIO_0__s_axi_arready)
                                                  , .s_axi_rdata(w_port__AXI_GPIO_0__s_axi_rdata)
                                                  , .s_axi_rresp(w_port__AXI_GPIO_0__s_axi_rresp)
                                                  , .s_axi_rvalid(w_port__AXI_GPIO_0__s_axi_rvalid)
                                                  , .s_axi_rready(w_port__AXI_GPIO_0__s_axi_rready)
                                                  , .s_axi_aclk(w_port__AXI_GPIO_0__s_axi_aclk)
                                                  , .s_axi_aresetn(w_port__AXI_GPIO_0__s_axi_aresetn)
                                                  , .gpio_io_i(w_port__AXI_GPIO_0__gpio_io_i) );

    design_0_axi_addr_cfg_0 design_0_axi_addr_cfg_0_Inst ( 
                                                            .S_AXI_AWADDR(w_port__axi_addr_cfg_0__S_AXI_AWADDR)
                                                          , .S_AXI_AWPROT(w_port__axi_addr_cfg_0__S_AXI_AWPROT)
                                                          , .S_AXI_AWVALID(w_port__axi_addr_cfg_0__S_AXI_AWVALID)
                                                          , .S_AXI_AWREADY(w_port__axi_addr_cfg_0__S_AXI_AWREADY)
                                                          , .S_AXI_WDATA(w_port__axi_addr_cfg_0__S_AXI_WDATA)
                                                          , .S_AXI_WSTRB(w_port__axi_addr_cfg_0__S_AXI_WSTRB)
                                                          , .S_AXI_WVALID(w_port__axi_addr_cfg_0__S_AXI_WVALID)
                                                          , .S_AXI_WREADY(w_port__axi_addr_cfg_0__S_AXI_WREADY)
                                                          , .S_AXI_BRESP(w_port__axi_addr_cfg_0__S_AXI_BRESP)
                                                          , .S_AXI_BVALID(w_port__axi_addr_cfg_0__S_AXI_BVALID)
                                                          , .S_AXI_BREADY(w_port__axi_addr_cfg_0__S_AXI_BREADY)
                                                          , .S_AXI_ARADDR(w_port__axi_addr_cfg_0__S_AXI_ARADDR)
                                                          , .S_AXI_ARPROT(w_port__axi_addr_cfg_0__S_AXI_ARPROT)
                                                          , .S_AXI_ARVALID(w_port__axi_addr_cfg_0__S_AXI_ARVALID)
                                                          , .S_AXI_ARREADY(w_port__axi_addr_cfg_0__S_AXI_ARREADY)
                                                          , .S_AXI_RDATA(w_port__axi_addr_cfg_0__S_AXI_RDATA)
                                                          , .S_AXI_RRESP(w_port__axi_addr_cfg_0__S_AXI_RRESP)
                                                          , .S_AXI_RVALID(w_port__axi_addr_cfg_0__S_AXI_RVALID)
                                                          , .S_AXI_RREADY(w_port__axi_addr_cfg_0__S_AXI_RREADY)
                                                          , .Trans_Length(32'b0)
                                                          , .S_AXI_ACLK(w_port__axi_addr_cfg_0__S_AXI_ACLK)
                                                          , .S_AXI_ARESETN(w_port__axi_addr_cfg_0__S_AXI_ARESETN)
                                                          , .WR_DDR_Addr_Begin()
                                                          , .WR_DDR_Addr_End()
                                                          , .RD_DDR_Addr_Begin()
                                                          , .RD_DDR_Addr_End() );

    design_0_AXI_IIC_0 design_0_AXI_IIC_0_Inst ( 
                                                  .us_axi_awaddr(w_port__AXI_IIC_0__us_axi_awaddr)
                                                , .us_axi_awvalid(w_port__AXI_IIC_0__us_axi_awvalid)
                                                , .us_axi_awready(w_port__AXI_IIC_0__us_axi_awready)
                                                , .us_axi_wdata(w_port__AXI_IIC_0__us_axi_wdata)
                                                , .us_axi_wvalid(w_port__AXI_IIC_0__us_axi_wvalid)
                                                , .us_axi_wready(w_port__AXI_IIC_0__us_axi_wready)
                                                , .us_axi_bresp(w_port__AXI_IIC_0__us_axi_bresp)
                                                , .us_axi_bvalid(w_port__AXI_IIC_0__us_axi_bvalid)
                                                , .us_axi_bready(w_port__AXI_IIC_0__us_axi_bready)
                                                , .us_axi_araddr(w_port__AXI_IIC_0__us_axi_araddr)
                                                , .us_axi_arvalid(w_port__AXI_IIC_0__us_axi_arvalid)
                                                , .us_axi_arready(w_port__AXI_IIC_0__us_axi_arready)
                                                , .us_axi_rdata(w_port__AXI_IIC_0__us_axi_rdata)
                                                , .us_axi_rresp(w_port__AXI_IIC_0__us_axi_rresp)
                                                , .us_axi_rvalid(w_port__AXI_IIC_0__us_axi_rvalid)
                                                , .us_axi_rready(w_port__AXI_IIC_0__us_axi_rready)
                                                , .aclk(w_port__AXI_IIC_0__aclk)
                                                , .aresetn(w_port__AXI_IIC_0__aresetn)
                                                , .ds_i2c_scl_o(w_port__AXI_IIC_0__ds_i2c_scl_o)
                                                , .ds_i2c_sda_o(w_port__AXI_IIC_0__ds_i2c_sda_o)
                                                , .ds_i2c_scl_i(w_port__AXI_IIC_0__ds_i2c_scl_i)
                                                , .ds_i2c_sda_i(w_port__AXI_IIC_0__ds_i2c_sda_i)
                                                , .ds_i2c_sda_t(w_port__AXI_IIC_0__ds_i2c_sda_t)
                                                , .ds_i2c_scl_t(w_port__AXI_IIC_0__ds_i2c_scl_t)
                                                , .i2c_int() );

    design_0_AXI_Protocol_Converter_1 design_0_AXI_Protocol_Converter_1_Inst ( 
                                                                                .us_axi_awid(w_port__AXI_Protocol_Converter_1__us_axi_awid)
                                                                              , .us_axi_awaddr(w_port__AXI_Protocol_Converter_1__us_axi_awaddr)
                                                                              , .us_axi_awlen(w_port__AXI_Protocol_Converter_1__us_axi_awlen)
                                                                              , .us_axi_awsize(w_port__AXI_Protocol_Converter_1__us_axi_awsize)
                                                                              , .us_axi_awburst(w_port__AXI_Protocol_Converter_1__us_axi_awburst)
                                                                              , .us_axi_awlock(w_port__AXI_Protocol_Converter_1__us_axi_awlock)
                                                                              , .us_axi_awcache(w_port__AXI_Protocol_Converter_1__us_axi_awcache)
                                                                              , .us_axi_awprot(w_port__AXI_Protocol_Converter_1__us_axi_awprot)
                                                                              , .us_axi_awqos(4'b0)
                                                                              , .us_axi_awvalid(w_port__AXI_Protocol_Converter_1__us_axi_awvalid)
                                                                              , .us_axi_awready(w_port__AXI_Protocol_Converter_1__us_axi_awready)
                                                                              , .us_axi_wdata(w_port__AXI_Protocol_Converter_1__us_axi_wdata)
                                                                              , .us_axi_wstrb(w_port__AXI_Protocol_Converter_1__us_axi_wstrb)
                                                                              , .us_axi_wlast(w_port__AXI_Protocol_Converter_1__us_axi_wlast)
                                                                              , .us_axi_wvalid(w_port__AXI_Protocol_Converter_1__us_axi_wvalid)
                                                                              , .us_axi_wready(w_port__AXI_Protocol_Converter_1__us_axi_wready)
                                                                              , .us_axi_bid(w_port__AXI_Protocol_Converter_1__us_axi_bid)
                                                                              , .us_axi_bresp(w_port__AXI_Protocol_Converter_1__us_axi_bresp)
                                                                              , .us_axi_bvalid(w_port__AXI_Protocol_Converter_1__us_axi_bvalid)
                                                                              , .us_axi_bready(w_port__AXI_Protocol_Converter_1__us_axi_bready)
                                                                              , .us_axi_arid(w_port__AXI_Protocol_Converter_1__us_axi_arid)
                                                                              , .us_axi_araddr(w_port__AXI_Protocol_Converter_1__us_axi_araddr)
                                                                              , .us_axi_arlen(w_port__AXI_Protocol_Converter_1__us_axi_arlen)
                                                                              , .us_axi_arsize(w_port__AXI_Protocol_Converter_1__us_axi_arsize)
                                                                              , .us_axi_arburst(w_port__AXI_Protocol_Converter_1__us_axi_arburst)
                                                                              , .us_axi_arlock(w_port__AXI_Protocol_Converter_1__us_axi_arlock)
                                                                              , .us_axi_arcache(w_port__AXI_Protocol_Converter_1__us_axi_arcache)
                                                                              , .us_axi_arprot(w_port__AXI_Protocol_Converter_1__us_axi_arprot)
                                                                              , .us_axi_arqos(4'b0)
                                                                              , .us_axi_arvalid(w_port__AXI_Protocol_Converter_1__us_axi_arvalid)
                                                                              , .us_axi_arready(w_port__AXI_Protocol_Converter_1__us_axi_arready)
                                                                              , .us_axi_rid(w_port__AXI_Protocol_Converter_1__us_axi_rid)
                                                                              , .us_axi_rdata(w_port__AXI_Protocol_Converter_1__us_axi_rdata)
                                                                              , .us_axi_rresp(w_port__AXI_Protocol_Converter_1__us_axi_rresp)
                                                                              , .us_axi_rlast(w_port__AXI_Protocol_Converter_1__us_axi_rlast)
                                                                              , .us_axi_rvalid(w_port__AXI_Protocol_Converter_1__us_axi_rvalid)
                                                                              , .us_axi_rready(w_port__AXI_Protocol_Converter_1__us_axi_rready)
                                                                              , .aclk(w_port__AXI_Protocol_Converter_1__aclk)
                                                                              , .aresetn(w_port__AXI_Protocol_Converter_1__aresetn)
                                                                              , .ds_axi_awaddr(w_port__AXI_Protocol_Converter_1__ds_axi_awaddr)
                                                                              , .ds_axi_awprot()
                                                                              , .ds_axi_awvalid(w_port__AXI_Protocol_Converter_1__ds_axi_awvalid)
                                                                              , .ds_axi_awready(w_port__AXI_Protocol_Converter_1__ds_axi_awready)
                                                                              , .ds_axi_wdata(w_port__AXI_Protocol_Converter_1__ds_axi_wdata)
                                                                              , .ds_axi_wstrb()
                                                                              , .ds_axi_wvalid(w_port__AXI_Protocol_Converter_1__ds_axi_wvalid)
                                                                              , .ds_axi_wready(w_port__AXI_Protocol_Converter_1__ds_axi_wready)
                                                                              , .ds_axi_bresp(w_port__AXI_Protocol_Converter_1__ds_axi_bresp)
                                                                              , .ds_axi_bvalid(w_port__AXI_Protocol_Converter_1__ds_axi_bvalid)
                                                                              , .ds_axi_bready(w_port__AXI_Protocol_Converter_1__ds_axi_bready)
                                                                              , .ds_axi_araddr(w_port__AXI_Protocol_Converter_1__ds_axi_araddr)
                                                                              , .ds_axi_arprot()
                                                                              , .ds_axi_arvalid(w_port__AXI_Protocol_Converter_1__ds_axi_arvalid)
                                                                              , .ds_axi_arready(w_port__AXI_Protocol_Converter_1__ds_axi_arready)
                                                                              , .ds_axi_rdata(w_port__AXI_Protocol_Converter_1__ds_axi_rdata)
                                                                              , .ds_axi_rresp(w_port__AXI_Protocol_Converter_1__ds_axi_rresp)
                                                                              , .ds_axi_rvalid(w_port__AXI_Protocol_Converter_1__ds_axi_rvalid)
                                                                              , .ds_axi_rready(w_port__AXI_Protocol_Converter_1__ds_axi_rready) );

    design_0_dvp_to_axis_0 design_0_dvp_to_axis_0_Inst ( 
                                                          .aclk(w_port__dvp_to_axis_0__aclk)
                                                        , .rst_n(w_port__dvp_to_axis_0__rst_n)
                                                        , .cam_pclk(w_port__dvp_to_axis_0__cam_pclk)
                                                        , .cam_vsync(w_port__dvp_to_axis_0__cam_vsync)
                                                        , .cam_href(w_port__dvp_to_axis_0__cam_href)
                                                        , .cam_data(w_port__dvp_to_axis_0__cam_data)
                                                        , .m_axis_tdata(w_port__dvp_to_axis_0__m_axis_tdata)
                                                        , .m_axis_tvalid(w_port__dvp_to_axis_0__m_axis_tvalid)
                                                        , .m_axis_tlast(w_port__dvp_to_axis_0__m_axis_tlast)
                                                        , .m_axis_tready(w_port__dvp_to_axis_0__m_axis_tready)
                                                        , .s2mm_fsync(w_port__dvp_to_axis_0__s2mm_fsync) );

    design_0_Constant_0 design_0_Constant_0_Inst ( 
                                                    .dout(w_port__Constant_0__dout) );

endmodule
