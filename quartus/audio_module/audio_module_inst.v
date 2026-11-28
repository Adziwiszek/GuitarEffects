	audio_module u0 (
		.clk_clk                                   (<connected-to-clk_clk>),                                   //                                 clk.clk
		.reset_reset_n                             (<connected-to-reset_reset_n>),                             //                               reset.reset_n
		.audio_0_avalon_left_channel_source_ready  (<connected-to-audio_0_avalon_left_channel_source_ready>),  //  audio_0_avalon_left_channel_source.ready
		.audio_0_avalon_left_channel_source_data   (<connected-to-audio_0_avalon_left_channel_source_data>),   //                                    .data
		.audio_0_avalon_left_channel_source_valid  (<connected-to-audio_0_avalon_left_channel_source_valid>),  //                                    .valid
		.audio_0_avalon_right_channel_source_ready (<connected-to-audio_0_avalon_right_channel_source_ready>), // audio_0_avalon_right_channel_source.ready
		.audio_0_avalon_right_channel_source_data  (<connected-to-audio_0_avalon_right_channel_source_data>),  //                                    .data
		.audio_0_avalon_right_channel_source_valid (<connected-to-audio_0_avalon_right_channel_source_valid>), //                                    .valid
		.audio_0_avalon_left_channel_sink_data     (<connected-to-audio_0_avalon_left_channel_sink_data>),     //    audio_0_avalon_left_channel_sink.data
		.audio_0_avalon_left_channel_sink_valid    (<connected-to-audio_0_avalon_left_channel_sink_valid>),    //                                    .valid
		.audio_0_avalon_left_channel_sink_ready    (<connected-to-audio_0_avalon_left_channel_sink_ready>),    //                                    .ready
		.audio_0_avalon_right_channel_sink_data    (<connected-to-audio_0_avalon_right_channel_sink_data>),    //   audio_0_avalon_right_channel_sink.data
		.audio_0_avalon_right_channel_sink_valid   (<connected-to-audio_0_avalon_right_channel_sink_valid>),   //                                    .valid
		.audio_0_avalon_right_channel_sink_ready   (<connected-to-audio_0_avalon_right_channel_sink_ready>)    //                                    .ready
	);

