// Module name and port declaration //
module Strt_Check (

input      wire     strt_chk_en ,   
input      wire     sampled_bit ,
input      wire     clk         ,
input      wire     rst         ,     
output     reg      strt_glitch 

);

always @ ( posedge clk or negedge rst )
  begin
       if(~rst)
         begin
              strt_glitch <= 'b0 ;
         end
       else if ( strt_chk_en && sampled_bit != 'b0 )
         begin
              strt_glitch <= 'b1 ;
         end
       else 
         begin
              strt_glitch <= 'b0 ;
         end 
  end 

endmodule