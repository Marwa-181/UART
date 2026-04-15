// Module name and port declaration //
module UART_RX_TOP (

input      wire                   RX_IN ,
input      wire                   PAR_EN ,
input      wire                   PAR_TYP ,
input      wire     [ 5 : 0 ]     PRESCALE ,
input      wire                   CLK ,
input      wire                   RST ,
output     wire                   DATA_VALID ,
output     wire     [ 7 : 0 ]     P_DATA ,
output     wire                   PAR_ERR ,
output     wire                   STP_ERR 

);

////////// Internal signals //////////
wire                   DAT_SAMP_EN ;
wire     [ 5 : 0 ]     EDGE_CNT ;
wire     [ 3 : 0 ]     BIT_CNT ;
wire                   ENABLE ;
wire                   DESER_EN ;
wire                   STP_CHK_EN ;
wire                   STRT_GLITCH ;
wire                   STRT_CHK_EN ;
wire                   PAR_CHK_EN ;
wire                   SAMPLED_BIT ;

////////// Start check instantiation //////////     
Strt_Check U1 ( 

.strt_chk_en ( STRT_CHK_EN ) ,
.sampled_bit ( SAMPLED_BIT ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.strt_glitch ( STRT_GLITCH ) 

);

////////// Stop check instantiation //////////  
Stop_Check U2 (

.stp_chk_en ( STP_CHK_EN ) ,
.sampled_bit ( SAMPLED_BIT ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.stp_err ( STP_ERR ) 

);

////////// Parity check instantiation //////////  
Parity_Check U3 (

.p_data ( P_DATA ) ,
.par_typ ( PAR_TYP ) ,
.par_chk_en ( PAR_CHK_EN ) ,
.sampled_bit ( SAMPLED_BIT ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.par_err ( PAR_ERR ) 

);

////////// FSM instantiation //////////  
FSM U4 (

.rx_in ( RX_IN ) ,
.par_en ( PAR_EN ) ,
.par_err ( PAR_ERR ) ,
.strt_glitch ( STRT_GLITCH ) ,
.stp_err ( STP_ERR ) ,
.bit_cnt ( BIT_CNT ) ,
.edge_cnt ( EDGE_CNT ) ,
.prescale ( PRESCALE ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.par_chk_en ( PAR_CHK_EN ) ,
.strt_chk_en ( STRT_CHK_EN ) ,
.stp_chk_en ( STP_CHK_EN ) ,
.data_valid ( DATA_VALID ) ,
.deser_en ( DESER_EN ) ,
.enable ( ENABLE ) ,
.dat_samp_en ( DAT_SAMP_EN ) 

);

////////// Edge bit counter instantiation //////////  
Edge_Bit_Counter U5 (

.enable ( ENABLE ) ,
.prescale ( PRESCALE ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.bit_cnt ( BIT_CNT ) ,
.edge_cnt ( EDGE_CNT ) 

);

////////// Deserializer instantiation //////////  
Deserializer U6 (

.deser_en ( DESER_EN ) ,
.sampled_bit ( SAMPLED_BIT ) ,
.edge_cnt ( EDGE_CNT ) ,
.prescale ( PRESCALE ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.p_data ( P_DATA ) 

);

////////// Data sampling instantiation //////////  
Data_Sampling U7 (

.rx_in ( RX_IN ) ,
.dat_samp_en ( DAT_SAMP_EN ) ,
.edge_cnt ( EDGE_CNT ) ,
.prescale ( PRESCALE ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.sampled_bit ( SAMPLED_BIT ) 

);

endmodule