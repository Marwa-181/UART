// Module name and port declaration 
module Serializer #( parameter data_width = 8 ) (

input      wire     [ data_width - 1 : 0 ]     p_data ,
input      wire                                clk ,
input      wire                                rst ,
input      wire                                ser_en ,
input      wire                                data_valid ,
input      wire                                busy ,
output     wire                                ser_done ,
output     wire                                ser_data 

);

reg     [ data_width - 1 : 0 ]     data_reg ;  
reg     [ 2 : 0 ]                  counter ;

assign ser_data = data_reg [ counter ] ;
assign ser_done = ( counter == 7 ) ? 1 : 0 ;

always @ ( posedge clk or negedge rst )
  begin 
       if ( ~rst )
         begin 
              counter <= 'b0 ;
         end
       else if ( data_valid && ~busy )
         begin
              data_reg <= p_data ; 
              counter <= 'b0 ;           
         end
       else if ( ser_en )
         begin
              counter <= counter + 1 ;            
         end
       
  end 
endmodule 
