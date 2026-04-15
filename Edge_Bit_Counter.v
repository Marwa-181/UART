// Module name and port declaration //
module Edge_Bit_Counter (

input      wire                   enable ,
input      wire     [ 5 : 0 ]     prescale ,
input      wire                   clk ,
input      wire                   rst ,
output     reg      [ 3 : 0 ]     bit_cnt ,
output     reg      [ 5 : 0 ]     edge_cnt

);

// Sequential always block //
always @ ( posedge clk or negedge rst )
  begin
       if ( ~rst )
         begin
              bit_cnt <= 'b0 ;
              edge_cnt <= 'b0 ;
         end
       else if ( enable && edge_cnt != prescale-1 )
         begin 
              edge_cnt <= edge_cnt + 1 ;
         end
       else if ( enable && edge_cnt == prescale-1 )
         begin
              // Bit counter is incrimented after we finish all the edges for each bit //
              bit_cnt <= bit_cnt + 1 ;
              edge_cnt <= 0 ;
         end

      else if ( !enable)
         begin
              bit_cnt <= 'b0 ;
         end
        
  end

endmodule
              