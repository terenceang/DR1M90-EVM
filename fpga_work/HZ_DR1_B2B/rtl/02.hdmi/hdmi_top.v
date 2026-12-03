
module hdmi_top (
    input wire  I_sys_clk,
    input wire  I_ext_rst,

    input wire  I_hpd,
    output wire O_ddc_scl,
    inout wire  IO_ddc_sda,

    output wire O_tmds_ch0_p,
    output wire O_tmds_ch1_p,
    output wire O_tmds_ch2_p,
    output wire O_tmds_clk_p,

    output wire        O_pixel_clk,
    input  wire [23:0] I_vdma_tdata,
    input  wire        I_vdma_tvalid,
    input  wire        I_vdma_tlast,
    input  wire        I_vdma_tuser,
    output wire        O_vdma_tready
);


     wire  I_i2s_BCLK;
     wire  I_i2s_LRCK;
     wire  I_i2s_DOUT;


    wire       S_pll_lock;//synthesis keep = true; 
    wire       S_rst;
	wire       S_pixel_clk;     //synthesis keep = true; 
    wire       S_serial_clk;

    wire       S_axis_s_user;  //synthesis keep; 
    wire       S_axis_s_valid;//synthesis keep; 
    wire       S_axis_s_last; //synthesis keep; 
    wire[23:0] S_axis_s_data; //synthesis keep; 
    wire       S_axis_s_ready;//synthesis keep; 

    wire       S_audio_valid;     
    wire[23:0] S_audio_left_data; 
    wire[23:0] S_audio_right_data;

    wire[9:0]  S_ch0_tmds_data; //synthesis keep; 
    wire[9:0]  S_ch1_tmds_data; //synthesis keep; 
    wire[9:0]  S_ch2_tmds_data; //synthesis keep; 
    wire[9:0]  S_clk_tmds_data; //synthesis keep; 

    wire       S_acr_valid; //synthesis keep; 
    wire[19:0] S_acr_cts;   //synthesis keep; 
    wire[19:0] S_acr_n;     //synthesis keep; 

    wire       S_key_trig;   //synthesis keep = true; 
    wire       S_edid_valid; //synthesis keep = true; 
    wire[7:0]  S_edid_data;  //synthesis keep = true; 

	hdmi_pll U_pll(
        .refclk   ( I_sys_clk    ),
        .reset    ( I_ext_rst    ),

        .lock     ( S_pll_lock   ),

        .clk0_out ( S_pixel_clk  ),
        .clk1_out ( S_serial_clk )
    );

    assign O_pixel_clk = S_pixel_clk;
    assign S_rst = ~S_pll_lock;

    I2S_receiver u_I2S_receiver(
        .I_clk              ( S_pixel_clk        ),
        .I_rst              ( S_rst              ),
  
        .I_i2s_BCLK         ( I_i2s_BCLK         ),
        .I_i2s_LRCK         ( I_i2s_LRCK         ),
        .I_i2s_DOUT         ( I_i2s_DOUT         ),
  
        .O_audio_valid      ( S_audio_valid      ),
        .O_audio_left_data  ( S_audio_left_data  ),
        .O_audio_right_data ( S_audio_right_data )
    );


    audio_arc_calculate#(
        .ACR_N         ( 6144 )
    )u_audio_arc_calculate(
        .I_clk         ( S_pixel_clk    ),
        .I_rst         ( S_rst          ),

        .I_audio_valid ( S_audio_valid  ),

        .O_acr_valid   ( S_acr_valid    ),
        .O_acr_cts     ( S_acr_cts      ),
        .O_acr_n       ( S_acr_n        )
    );


    key_remove_shakes u_key_remove_shakes(
        .I_clk          ( S_pixel_clk ),
        .I_rst_n        ( S_pll_lock  ),
        .I_key_in       ( ~I_hpd      ),
        .O_key_trig_out ( S_key_trig  )
    );



    video_source_test#(
        .HTOTAL        ( 1650 ),
        .HACTIVE       ( 1280 ),
        .HFP           ( 110  ),
        .HSA           ( 40   ),
        .HBP           ( 220  ),
        .VTOTAL        ( 750  ),
        .VACTIVE       ( 720  ),
        .VFP           ( 5    ),
        .VSA           ( 5    ),
        .VBP           ( 20   )
    )U_video_source_test(
        .I_clk         ( S_pixel_clk    ),
        .I_rst         ( S_rst          ),

        .I_tpg_trig_en ( 1'b1           ),

        .O_video_user  ( S_axis_s_user  ),
        .O_video_valid ( S_axis_s_valid ),
        .O_video_last  ( S_axis_s_last  ),
        .O_video_data  ( S_axis_s_data  ),
        .I_video_ready ( S_axis_s_ready )
    );


    // Frame-synchronized timed bridge from VDMA AXI4-Stream to HDMI core.
    // Aligns VDMA SOF (I_vdma_tuser) to the 720p60 active-video start (S_axis_s_user),
    // and outputs a dark-blue fallback when VDMA is idle so HDMI never loses lock.
    reg  S_vdma_synced;
    wire S_drain_to_sof = !S_vdma_synced && !S_axis_s_valid && I_vdma_tvalid && !I_vdma_tuser;
    wire S_vdma_ready   = S_drain_to_sof || (S_vdma_synced && S_axis_s_valid) || (!S_vdma_synced && S_axis_s_user && I_vdma_tvalid && I_vdma_tuser);

    assign O_vdma_tready = S_vdma_ready;

    always @(posedge S_pixel_clk or posedge S_rst) begin
        if (S_rst)
            S_vdma_synced <= 1'b0;
        else if (S_axis_s_user) begin
            if (I_vdma_tvalid && I_vdma_tuser)
                S_vdma_synced <= 1'b1;
            else
                S_vdma_synced <= 1'b0;
        end
    end

    wire [23:0] S_hdmi_pixel_data = ((S_vdma_synced || (S_axis_s_user && I_vdma_tuser)) && I_vdma_tvalid)
                                    ? I_vdma_tdata
                                    : 24'h000040;

    hdmi_1_4b_transmitter_core_wrapper#(
        .DEVICE                 ( "DR1"   ),

        .HTOTAL        ( 1650 ),
        .HACTIVE       ( 1280 ),
        .HFP           ( 110  ),
        .HSA           ( 40   ),
        .HBP           ( 220  ),
        .VTOTAL        ( 750  ),
        .VACTIVE       ( 720  ),
        .VFP           ( 5    ),
        .VSA           ( 5    ),
        .VBP           ( 20   ),
		.VIDEO_VIC              ( 4        ),

        .VIDEO_TPG              ( "Disable" ),
        .VIDEO_FORMAT           ( "RGB"    ),

        .AUDIO_SAMPLE_RATE      ( "48K"    ),
        
        .IIC_SCL_DIV            ( 125      )
    )u_hdmi_1_4b_transmitter_core_wrapper(
        .I_pixel_clk        ( S_pixel_clk        ),
        .I_rst              ( S_rst              ),

        .I_edid_read_trig   ( S_key_trig         ),
        .O_edid_read_valid  ( S_edid_valid       ),
        .O_edid_read_data   ( S_edid_data        ),

        .I_axis_s_user      ( S_axis_s_user      ),
        .I_axis_s_valid     ( S_axis_s_valid     ),
        .I_axis_s_last      ( S_axis_s_last      ),
        .I_axis_s_data      ( S_hdmi_pixel_data  ),
        .O_axis_s_ready     ( S_axis_s_ready     ),

        .I_audio_valid      ( S_audio_valid      ),
        .I_audio_left_data  ( S_audio_left_data  ),
        .I_audio_right_data ( S_audio_right_data ),

        .I_acr_valid        ( S_acr_valid        ),
        .I_acr_cts          ( S_acr_cts          ),
        .I_acr_n            ( S_acr_n            ),

        .O_video_locked     ( ),

        .O_ddc_scl          ( O_ddc_scl          ),
        .IO_ddc_sda         ( IO_ddc_sda         ),

        .O_ch0_tmds_data    ( S_ch0_tmds_data    ),
        .O_ch1_tmds_data    ( S_ch1_tmds_data    ),
        .O_ch2_tmds_data    ( S_ch2_tmds_data    ),
        .O_clk_tmds_data    ( S_clk_tmds_data    )
    );


    hdmi_phy_wrapper  #(
        .DEVICE ( "DR1" )  //"EF2","EF3","EF4","SF1","EG","PH1A","PH1P","DR1"
    )u_hdmi2phy_wrapper(
        .I_pixel_clk        ( S_pixel_clk     ),
        .I_serial_clk       ( S_serial_clk    ),
        .I_rst              ( S_rst           ),

        .I_tmds_channel_0   ( S_ch0_tmds_data ),
        .I_tmds_channel_1   ( S_ch1_tmds_data ),
        .I_tmds_channel_2   ( S_ch2_tmds_data ),
        .I_tmds_channel_clk ( S_clk_tmds_data ),

        .O_tmds_ch0_p       ( O_tmds_ch0_p    ),
        .O_tmds_ch1_p       ( O_tmds_ch1_p    ),
        .O_tmds_ch2_p       ( O_tmds_ch2_p    ),
        .O_tmds_clk_p       ( O_tmds_clk_p    )
    );


endmodule