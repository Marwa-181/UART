///////////////////////////////////////////////////////////
// Time scaling " time_unit = 1ns & time_precision = 1ps //
///////////////////////////////////////////////////////////

`timescale 1ns/1ps 



//////////////////////////////////////////////////////////
/////////////// module name & no interface ///////////////
//////////////////////////////////////////////////////////

module TOP_TB #( parameter DATA_WIDTH_TB = 8 ) ();



//////////////////////////////////////////////////////////
///////////// Testbench signals declaration //////////////
//////////////////////////////////////////////////////////

reg     [ DATA_WIDTH_TB - 1 : 0 ]     P_DATA_TB ;
reg                                   DATA_VALID_TB ;
reg                                   PAR_EN_TB ;
reg                                   PAR_TYP_TB ;
reg                                   CLK_TB ;
reg                                   RST_TB ;
wire                                  BUSY_TB ;
wire                                  TX_OUT_TB ;

reg      [ 10 : 0 ]                   OUTPUT_WITH_PARITY ;
reg      [ 9 : 0 ]                    OUTPUT_WITHOUT_PARITY ;


//////////////////////////////////////////////////////////
/////////////////////// Parameters ///////////////////////
//////////////////////////////////////////////////////////

parameter clk_period = 5 ;



//////////////////////////////////////////////////////////
/////////////////////// loop  ///////////////////////
//////////////////////////////////////////////////////////

integer i ;



//////////////////////////////////////////////////////////
////////////////////// Initial block /////////////////////
//////////////////////////////////////////////////////////

initial 
  begin 

       $dumpfile ( " TOP.vcd " ) ;
       $dumpvars ;

       //// Initialization ////
       Initialize ();

       ///// Reset /////
       Reset ();

      ///// Track the busy flag /////
      $monitor( " BUSY = %0d at time %0d " , BUSY_TB , $time ) ;

      ///// Transmit data with even parity /////
      Data_With_Even_Parity ( 'b11010011 , 'b1 , 'b1 , 'b0 , OUTPUT_WITH_PARITY ) ;
      Check_UART_Output ( 'b01100101111 , OUTPUT_WITH_PARITY ) ;

      ///// Transmit data with odd parity /////
      Data_With_Odd_Parity ( 'b11010011 , 'b1 , 'b1 , 'b1 , OUTPUT_WITH_PARITY ) ;
      Check_UART_Output ( 'b01100101101 , OUTPUT_WITH_PARITY ) ;

      ///// Transmit data without parity /////
      Data_Without_Parity ( 'b11010011 , 'b1 , 'b0 , OUTPUT_WITHOUT_PARITY ) ;
      Check_UART_Output ( 'b0110010111 , OUTPUT_WITHOUT_PARITY ) ;

     #(20*clk_period);
     $finish;

  end

       



//////////////////////////////////////////////////////////
////////////////////////// TASKS /////////////////////////
//////////////////////////////////////////////////////////

//////////////////// Initialization /////////////////////

task Initialize ;
  begin 

       P_DATA_TB = 'b0 ;
       DATA_VALID_TB = 'b0 ;
       PAR_EN_TB = 'b0 ;
       PAR_TYP_TB = 'b0 ;
       CLK_TB = 'b0 ;
       RST_TB = 'b0 ;

  end
endtask

//////////////////////// Reset /////////////////////////

task Reset ;
  begin 

       RST_TB = 'b1 ;
       #clk_period
       RST_TB = 'b0 ;
       #clk_period
       RST_TB = 'b1 ;       

  end
endtask


//////////////////////// Transmit data with even parity /////////////////////////

task Data_With_Even_Parity ;
 input     reg     [ DATA_WIDTH_TB - 1 : 0 ]     in_data ;  
 input     reg                                   data_validation ; 
 input     reg                                   parity_enable ;
 input     reg                                   parity_type ; 
 output    reg     [ 10 : 0 ]                    gen_output ;

 begin
      
      P_DATA_TB = in_data ;
      DATA_VALID_TB = data_validation ;
      PAR_EN_TB = parity_enable ;
      PAR_TYP_TB = parity_type ;
      #clk_period

      DATA_VALID_TB = 'b0 ;
      

      for ( i = 10 ; i >= 0 ; i = i - 1 )
        begin
             gen_output[i] = TX_OUT_TB ;
             #clk_period ;
        end

 end       
endtask 
 
//////////////////////// Transmit data with odd parity /////////////////////////  
  
task Data_With_Odd_Parity ;
 input     reg     [ DATA_WIDTH_TB - 1 : 0 ]     in_data ;  
 input     reg                                   data_validation ; 
 input     reg                                   parity_enable ;
 input     reg                                   parity_type ; 
 output    reg     [ 10 : 0 ]                    gen_output ;

 begin

      P_DATA_TB = in_data ;
      DATA_VALID_TB = data_validation ;
      PAR_EN_TB = parity_enable ;
      PAR_TYP_TB = parity_type ;
      #clk_period

      DATA_VALID_TB = 'b0 ;
      

      for ( i = 10 ; i >= 0 ; i = i - 1 )
        begin
             gen_output[i] = TX_OUT_TB ;
             #clk_period ;
        end 

 end       
endtask

//////////////////////// Transmit data with odd parity /////////////////////////  
  
task Data_Without_Parity ;
 input     reg     [ DATA_WIDTH_TB - 1 : 0 ]     in_data ;  
 input     reg                                   data_validation ; 
 input     reg                                   parity_enable ;
 output    reg     [ 9 : 0 ]                     gen_output ;

 begin

      P_DATA_TB = in_data ;
      DATA_VALID_TB = data_validation ;
      PAR_EN_TB = parity_enable ;
      #clk_period

      DATA_VALID_TB = 'b0 ;
      

      for ( i = 9 ; i >= 0 ; i = i - 1 )
        begin
             gen_output[i] = TX_OUT_TB ;
             #clk_period ;
        end

 end       
endtask

//////////////////////// Check UART output /////////////////////////

task Check_UART_Output ;
 input     reg     [ 10 : 0 ]     expected_tx ;
 input     reg     [ 10 : 0 ]     gen_output ;

 begin 

      if ( gen_output == expected_tx  )
        begin 
             $display( " Testcase passed at time %0d : gen_output = %h, Expected = %h ", $time, gen_output , expected_tx ) ;
        end
      else 
        begin
             $display( " Testcase failed at time %0d : gen_output = %h, Expected = %h ", $time, gen_output , expected_tx ) ;
        end

 end
endtask

//////////////////////////////////////////////////////////
//////////////////// Clock generation ////////////////////
//////////////////////////////////////////////////////////

always #(clk_period/2.0) CLK_TB = ~CLK_TB ;



//////////////////////////////////////////////////////////
/////////////////// Dut instantiation ////////////////////
//////////////////////////////////////////////////////////

TOP #( .DATA_WIDTH ( DATA_WIDTH_TB ) ) DUT (

.P_DATA ( P_DATA_TB ) ,
.DATA_VALID ( DATA_VALID_TB ) ,
.PAR_EN ( PAR_EN_TB ) ,
.PAR_TYP ( PAR_TYP_TB ) ,
.CLK ( CLK_TB ) ,
.RST ( RST_TB ) ,
.BUSY ( BUSY_TB ) ,
.TX_OUT ( TX_OUT_TB )

);


endmodule












