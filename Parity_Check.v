// Module name and port declaration //
module Parity_Check #( parameter data_width = 8 ) 
(

input      wire     [ data_width - 1 : 0 ]     p_data ,
input      wire                                par_typ ,  
input      wire                                par_chk_en ,
input      wire                                sampled_bit ,
input      wire                                clk ,
input      wire                                rst ,
output     reg                                 par_err 

);

////////// Internal signals //////////
wire    even_parity ;
wire    odd_parity ;

////////// Assign Internal signals //////////  
assign  even_parity  = ^p_data ;
assign  odd_parity   = ~^p_data ;

////////// Sequential always block ////////// 
always @ ( posedge clk or negedge rst )
  begin
       if ( ~rst )
         begin
              par_err <= 'b0 ;
         end
       else if ( par_chk_en && ~par_typ && even_parity != sampled_bit )
         begin
              par_err <= 'b1 ;
         end
       else if ( par_chk_en && ~par_typ && even_parity == sampled_bit )
         begin
              par_err <= 'b0 ;
         end
       else if ( par_chk_en && par_typ && odd_parity != sampled_bit )
         begin 
              par_err <= 'b1 ;
         end
       else if ( par_chk_en && par_typ && odd_parity == sampled_bit )
         begin 
              par_err <= 'b0 ;
         end
  end

endmodule
