//// Module name and port declaration ////
module Parity_Calc #( parameter data_width = 8 ) (

input      wire     [ data_width - 1 : 0 ]     p_data ,      
input      wire                                data_valid ,
input      wire                                par_typ ,
input      wire                                clk ,
input      wire                                busy ,
output     reg                                 par_bit

);



//// Sequential always ////
always @ ( posedge clk )
  begin 
       if ( data_valid && ~par_typ && ~busy )
         begin
              par_bit <= ^ p_data ;
         end
       else if ( data_valid && par_typ && ~busy )
         begin
              par_bit <= ~^ p_data ;
         end
  end

endmodule        
