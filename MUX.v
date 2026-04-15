//// Module name and port declaration ////
module MUX (

input      wire     [ 1 : 0 ]     mux_sel ,
input      wire                   start_bit ,
input      wire                   stop_bit ,
input      wire                   ser_data ,
input      wire                   par_bit ,
output     reg                    tx_out  

);


//// Combinational always for Mux ////
always @ ( * )
  begin
       case ( mux_sel )
       2'b00 : tx_out = start_bit ;       
       2'b01 : tx_out = stop_bit ;      
       2'b10 : tx_out = ser_data ;
       2'b11 : tx_out = par_bit ;
       endcase
  end

endmodule
       
