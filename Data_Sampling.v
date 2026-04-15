module Data_Sampling (

input      wire                   rx_in ,
input      wire                   dat_samp_en ,
input      wire     [ 5 : 0 ]     edge_cnt ,
input      wire     [ 5 : 0 ]     prescale ,
input      wire                   clk ,
input      wire                   rst ,
output     reg                    sampled_bit 

);

reg     [ 2 : 0 ]     samples_reg ;

always @ ( posedge clk or negedge rst )
  begin
       if ( ~rst )
         begin 
              samples_reg <= 'b0 ;
         end
       else if ( dat_samp_en && edge_cnt == ( prescale/2 ) - 1 )
         begin
              samples_reg[0] <= rx_in ;
         end
       else if ( dat_samp_en && edge_cnt == ( prescale/2 ) )
         begin
              samples_reg[1] <= rx_in ;
         end
       else if ( dat_samp_en && edge_cnt == ( prescale/2 ) + 1 )
         begin
              samples_reg[2] <= rx_in ;
         end
  end 

always @ ( posedge clk or negedge rst)
  begin
       if ( ~rst )
         begin 
              sampled_bit <= 'b0 ;
         end
       else if ( dat_samp_en && edge_cnt == ( prescale/2 ) + 1 )
         begin
         case ( samples_reg )
         'b000 : sampled_bit <= 1'b0 ;
         'b001 : sampled_bit <= 1'b0 ;
         'b010 : sampled_bit <= 1'b0 ;
         'b011 : sampled_bit <= 1'b1 ;
         'b100 : sampled_bit <= 1'b0 ;
         'b101 : sampled_bit <= 1'b1 ;
         'b110 : sampled_bit <= 1'b1 ;
         'b111 : sampled_bit <= 1'b1 ;
         endcase
         end
  end             
endmodule

        
              


              
