module Deserializer #( parameter data_width = 8 )
(

input      wire                               deser_en ,
input      wire                               sampled_bit ,
input      wire    [ 5 : 0 ]                  edge_cnt ,
input      wire    [ 5 : 0 ]                  prescale ,
input      wire                               clk ,
input      wire                               rst ,
output     reg     [ data_width - 1 : 0 ]     p_data 

);

reg     [ data_width - 1 : 0 ]     data_reg ;
reg     [ 3 : 0 ]     bit_counter ;

always @ ( posedge clk or negedge rst )
  begin
       if ( ~rst )
         begin 
              data_reg <= 'b0 ;
              bit_counter <= 'b0 ;
              p_data <= 'b0 ;
         end
       else if ( deser_en && bit_counter < 8 &&  edge_cnt == (prescale/2)+2 ) // the last sampling at (prescale/2)+1 after that the sampled bit will be stable
         begin 
              data_reg [ bit_counter ] <= sampled_bit ;
              bit_counter <= bit_counter + 1 ;
         end
       else if ( bit_counter == 8 )
         begin
              p_data <= data_reg ;
              bit_counter <= 'b0 ;
         end 
  end

endmodule
