// Module name and port declaration //
module Stop_Check (

input      wire     stp_chk_en ,    
input      wire     sampled_bit ,
input      wire     clk ,
input      wire     rst ,
output     reg      stp_err 

);

always @ ( posedge clk or negedge rst )
  begin
       if(~rst)
         begin
              stp_err <= 'b0 ;
         end
       else if ( stp_chk_en && sampled_bit != 'b1 )
         begin
              stp_err <= 'b1 ;
         end
       else 
         begin
              stp_err <= 'b0 ;
         end
  end

endmodule