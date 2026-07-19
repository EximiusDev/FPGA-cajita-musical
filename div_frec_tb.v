`default_nettype none
`define DUMPSTR(x) `"x.vcd`"
// `timescale <time_unit> / <time_precision>
`timescale 100 ns / 10 ns

module div_frec_tb();

//-- Simulation time: 1us (10 * 100ns)
parameter DURATION = 100;

//-- Clock signal. It is not used in this simulation
reg clk_test = 0;
reg clk2_test = 0;
always #1 clk_test = ~clk_test;

//wire [3:0] count_test;

//-- Instantiate the unit to test
div_frec UUT (
         .clk(clk_test),
         .clk2(clk2_test)
         );

initial begin
    //-- File were to store the simulation results
  $dumpfile(`DUMPSTR(`VCD_OUTPUT));
  $dumpvars(0, div_frec_tb);
  
/*   #1
  reset_test = 1;
  up_test = 0;
  down_test = 0;
  #1
  reset_test = 0;
  #1  
  up_test = 1'b1;
  down_test = 1'b0;
  #30
  up_test = 1'b0;
  down_test = 1'b1;
 */  
   #(DURATION) $display("End of simulation");

    clk = 0;
    clk2=0;
    #100;

  $finish;
end




endmodule