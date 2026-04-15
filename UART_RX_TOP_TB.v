///////////////////////////////////////////////////////////
// Time scaling " time_unit = 1us & time_precision = 1ns //
///////////////////////////////////////////////////////////

`timescale 1us/1ns 

//////////////////////////////////////////////////////////
/////////////// module name & no interface ///////////////
//////////////////////////////////////////////////////////

module UART_RX_TOP_TB ();

reg                    RX_IN_TB ;
reg                    PAR_EN_TB ;
reg                    PAR_TYP_TB ;
reg      [ 5 : 0 ]     PRESCALE_TB ;
reg                    CLK_TB ;
reg                    RST_TB ;
wire                   PAR_ERR_TB ;
wire                   STP_ERR_TB ;
wire                   DATA_VALID_TB ;
wire     [ 7 : 0 ]     P_DATA_TB ; 

reg                    TX_CLK_TB ;


    
    
//////////////////////////////////////////////////////////
/////////////////// Dut instantiation ////////////////////
//////////////////////////////////////////////////////////

UART_RX_TOP DUT (

.RX_IN        ( RX_IN_TB ) ,
.PAR_EN       ( PAR_EN_TB ) ,
.PAR_TYP      ( PAR_TYP_TB ) ,
.PRESCALE     ( PRESCALE_TB ) ,
.CLK          ( CLK_TB ) ,
.RST          ( RST_TB ) ,
.PAR_ERR      ( PAR_ERR_TB ) ,  
.STP_ERR      ( STP_ERR_TB ) ,
.DATA_VALID   ( DATA_VALID_TB ) ,
.P_DATA       ( P_DATA_TB ) 

);


//////////////////////////////////////////////////////////
////////////////////// Parameters ////////////////////////
//////////////////////////////////////////////////////////

parameter   TX_CLK_PER = 8.68 ;




//////////////////////////////////////////////////////////
////////////////////// Initial block /////////////////////
//////////////////////////////////////////////////////////

initial
  begin
       $dumpfile ( "UART_RX.VCD" ) ;
       $dumpvars ;

       Initialize ();
       Reset ();

       //prescale = 8
       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b0 , 'b1 , 'd8 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd1) ;
       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b1 , 'b0 , 'd8 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd2 ) ;
       UART_TRANSMIT_WITHOUT_PARITY ( 'b11101001 , 'b0 , 'd8 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd3 ) ;

       //prescale = 16

       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b0 , 'b1 , 'd16 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd4 ) ;
       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b1 , 'b0 , 'd16 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd5 ) ;
       UART_TRANSMIT_WITHOUT_PARITY ( 'b11101001 , 'b0 , 'd16 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd6 ) ;

       //prescale = 32

       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b0 , 'b1 , 'd32 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd7 ) ;
       UART_TRANSMIT_WITH_PARITY ( 'b11101001 , 'b1 , 'b1 , 'b0 , 'd32 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd8 ) ;
       UART_TRANSMIT_WITHOUT_PARITY ( 'b11101001 , 'b0 , 'd32 ) ;
       CHECK_OUTPUT ( 'b11101001 , 'd9 ) ;

       #( 20*TX_CLK_PER )
        $finish ;
 
  end
//////////////////////////////////////////////////////////
//////////////////// CLK generation //////////////////////
//////////////////////////////////////////////////////////

always #(TX_CLK_PER/2.0)              TX_CLK_TB = ~TX_CLK_TB ;
always #(TX_CLK_PER/PRESCALE_TB/2.0)  CLK_TB = ~CLK_TB ;
//////////////////////////////////////////////////////////
////////////////////////// TASKS /////////////////////////
//////////////////////////////////////////////////////////

//////////////////// Initialization /////////////////////

task Initialize ();
  begin
       
       RX_IN_TB = 'd1 ;
       PAR_EN_TB = 'd0 ;
       PAR_TYP_TB = 'd0 ;
       PRESCALE_TB = 'd8 ;
       CLK_TB = 'd0 ;
       RST_TB = 'd0 ;
       TX_CLK_TB = 'd0 ;

  end
endtask

//////////////////////// Reset /////////////////////////

task Reset ();
  begin
       RST_TB = 'd1 ;
       #TX_CLK_PER
       RST_TB = 'd0 ;
       #TX_CLK_PER
       RST_TB = 'd1 ; 
  end
endtask

////////////// Transmit to receiver with parity //////////////

task UART_TRANSMIT_WITH_PARITY ;
  input  reg  [ 7 : 0 ]  data ;
  input  reg             parity_enable ;
  input  reg             parity_type ;
  input  reg             parity_bit ;
  input  reg  [ 5 : 0 ]  prescale ;
  integer  i ;

    begin 
         
         PAR_EN_TB = parity_enable ;
         PAR_TYP_TB = parity_type ;
         PRESCALE_TB = prescale ;
     
         //// Start_Bit ////
        @(posedge TX_CLK_TB)
         RX_IN_TB = 'b0 ;

         //// 1-BIT TIME ////
         for ( i = 0 ; i < 8 ; i = i + 1 )
           begin
                @(posedge TX_CLK_TB)
                RX_IN_TB = data[i] ;
                
           end

         @(posedge TX_CLK_TB)
         RX_IN_TB = parity_bit ;
        
         @(posedge TX_CLK_TB)
         RX_IN_TB = 'b1 ;
         
    end
  endtask

////////////// Transmit to receiver without parity //////////////

task UART_TRANSMIT_WITHOUT_PARITY ;
  input  reg  [ 7 : 0 ]  data ;
  input  reg             parity_enable ;
  input  reg  [ 5 : 0 ]           prescale ;
  integer  i ;

    begin 
         
         PAR_EN_TB = parity_enable ;
         PRESCALE_TB = prescale ;

         //// Start_Bit ////
        @(posedge TX_CLK_TB)
         RX_IN_TB = 'b0 ;

         //// 1-BIT TIME ////  

         for ( i = 0 ; i < 8 ; i = i + 1 )
           begin
                @(posedge TX_CLK_TB)
                RX_IN_TB = data[i] ;      
           end
         

         @(posedge TX_CLK_TB)
         RX_IN_TB = 'b1 ;
         
    end
  endtask

////////////// Check the received data //////////////
       
task CHECK_OUTPUT ;
 input     reg     [ 7 : 0 ]     expected ;
 input             [ 3 : 0 ]     num      ;
    begin
        @(posedge DATA_VALID_TB);
        if (P_DATA_TB == expected)
            $display("TESTCASE %d PASSED   Expected: %0b, Generated: %0b at time %0d", num ,expected, P_DATA_TB, $time);
        else
            $display("TESTCASE FAILED   Expected: %0b, Generated: %0b at time %0d", expected, P_DATA_TB, $time);
    end
  endtask  

endmodule     
       
       
