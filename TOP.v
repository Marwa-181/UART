//// Modulename and interface ////
module TOP #( parameter DATA_WIDTH = 8 ) (

input      wire     [ DATA_WIDTH - 1 : 0 ]     P_DATA ,
input      wire                                DATA_VALID ,
input      wire                                PAR_EN ,
input      wire                                PAR_TYP ,
input      wire                                CLK ,
input      wire                                RST ,
output     wire                                BUSY ,
output     wire                                TX_OUT 

);


//// Internal signal declaration ////
wire     [ 1 : 0 ]     MUX_SEL ;
wire                   SER_DATA ;
wire                   PAR_BIT ;
wire                   SER_DONE ;
wire                   SER_EN ;
     
//// Instantiation of Serializer ////
Serializer #( .data_width ( DATA_WIDTH ) ) Ser_U1 (

.p_data ( P_DATA ) ,
.ser_en ( SER_EN ) ,
.ser_done ( SER_DONE ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.data_valid ( DATA_VALID ) ,
.busy ( BUSY ) ,
.ser_data ( SER_DATA ) 

);

//// Instantiation of FSM ////
FSM FSM_U2 (

.data_valid ( DATA_VALID ) ,
.par_en ( PAR_EN ) ,
.ser_done ( SER_DONE ) ,
.ser_en ( SER_EN ) ,
.mux_sel ( MUX_SEL ) ,
.clk ( CLK ) ,
.rst ( RST ) ,
.busy ( BUSY ) 

);

//// Instantiation of Parity calculation ////
Parity_Calc #( .data_width ( DATA_WIDTH ) ) Parity_Calc_U3 (

.p_data ( P_DATA ) ,
.data_valid ( DATA_VALID ) ,
.par_typ ( PAR_TYP ) ,
.clk ( CLK ) ,
.busy ( BUSY ) ,
.par_bit ( PAR_BIT )

);

//// Instantiation of MUX ////
MUX MUX_U4 (

.mux_sel ( MUX_SEL ) ,
.start_bit ( 'b0 ) ,
.stop_bit ( 'b1 ) ,
.ser_data ( SER_DATA ) ,
.par_bit ( PAR_BIT ) ,
.tx_out ( TX_OUT ) 

);

 endmodule 