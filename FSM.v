// Module name and port declaration
module FSM (

input      wire                   data_valid ,
input      wire                   ser_done ,
input      wire                   par_en ,
input      wire                   clk ,
input      wire                   rst ,
output     reg                    ser_en ,
output     reg      [ 1 : 0 ]     mux_sel ,
output     reg                    busy 

);

// State encoding
localparam     [ 2 : 0 ]     idle = 'b000 ,
                             start = 'b001 ,
                             data = 'b011 ,
                             parity = 'b010 ,
                             stop = 'b110 ;

            
// Internal signals declaration 
reg     [ 2 : 0 ]     current_state ;
reg     [ 2 : 0 ]     next_state ;
  

// State transition   
always @ ( posedge clk or negedge rst ) 
  begin 
       if ( ~rst )
         begin 
              current_state <= idle ;    
         end
       else 
         begin
              current_state <= next_state ;
         end
  end

// Next state logic 
always @ ( * )
  begin 
       case ( current_state )
        
       idle : begin 
                   if ( data_valid )
                     begin 
                          next_state = start ;
                     end
                   else
                     begin 
                          next_state = idle ;
                     end
              end
       start : next_state = data ;

       data : begin 
                   if ( ser_done == 'b0 )
                     begin
                          next_state = data ;
                     end     
                   else if ( par_en )
                     begin 
                          next_state = parity ;
                     end
                   else 
                       begin 
                            next_state = stop ;
                       end
              end
       parity : next_state = stop ;
       stop : next_state = idle ;
       default : next_state = idle ;
       
       endcase
  end

// Output logic
always @ ( * ) 
  begin
       case ( current_state )
        
       idle : begin 
                   ser_en = 'b0 ;
                   mux_sel = 'b01 ;
                   busy = 'b0 ;
               end                               
       start : begin 
                   ser_en = 'b0 ;
                   mux_sel = 'b00 ;
                   busy = 'b1 ;
               end
       data : begin 
                   ser_en = 'b1 ;
                   mux_sel = 'b10 ;
                   busy = 'b1 ;
               end
       parity : begin 
                   ser_en = 'b0 ;
                   mux_sel = 'b11 ;
                   busy = 'b1 ;
               end
       stop : begin 
                   ser_en = 'b0 ;
                   mux_sel = 'b01 ;
                   busy = 'b1 ;
               end
       default : begin 
                   ser_en = 'b0 ;
                   mux_sel = 'b01 ;
                   busy = 'b0 ;
                 end 
       
       endcase
  end   
        
endmodule