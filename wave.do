onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TB -color Blue /TOP_TB/CLK_TB
add wave -noupdate -expand -group TB /TOP_TB/RST_TB
add wave -noupdate -expand -group TB /TOP_TB/DATA_VALID_TB
add wave -noupdate -expand -group TB -color Magenta -format Literal /TOP_TB/TX_OUT_TB
add wave -noupdate -expand -group TB -color Blue /TOP_TB/BUSY_TB
add wave -noupdate -expand -group TB /TOP_TB/P_DATA_TB
add wave -noupdate -expand -group TB /TOP_TB/PAR_EN_TB
add wave -noupdate -expand -group TB /TOP_TB/PAR_TYP_TB
add wave -noupdate -expand -group TB /TOP_TB/OUTPUT_WITH_PARITY
add wave -noupdate -expand -group TB /TOP_TB/OUTPUT_WITHOUT_PARITY
add wave -noupdate -expand -group TB /TOP_TB/i
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/p_data
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/counter
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/ser_en
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/data_valid
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/busy
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/ser_done
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/ser_data
add wave -noupdate -expand -group Serializer /TOP_TB/DUT/Ser_U1/data_reg
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/idle
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/start
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/data
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/parity
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/stop
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/data_valid
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/ser_done
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/par_en
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/ser_en
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/mux_sel
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/busy
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/current_state
add wave -noupdate -expand -group FSM /TOP_TB/DUT/FSM_U2/next_state
add wave -noupdate -expand -group ParityCalc /TOP_TB/DUT/Parity_Calc_U3/data_width
add wave -noupdate -expand -group ParityCalc /TOP_TB/DUT/Parity_Calc_U3/p_data
add wave -noupdate -expand -group ParityCalc /TOP_TB/DUT/Parity_Calc_U3/data_valid
add wave -noupdate -expand -group ParityCalc /TOP_TB/DUT/Parity_Calc_U3/par_typ
add wave -noupdate -expand -group ParityCalc /TOP_TB/DUT/Parity_Calc_U3/par_bit
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/mux_sel
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/start_bit
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/stop_bit
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/ser_data
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/par_bit
add wave -noupdate -expand -group MUX /TOP_TB/DUT/MUX_U4/tx_out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {48933 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {34937 ps} {170105 ps}
