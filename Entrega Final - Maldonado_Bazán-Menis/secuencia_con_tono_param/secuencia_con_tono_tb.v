//`default_nettype none
`define DUMPSTR(x) `"x.vcd`"
// `timescale <time_unit> / <time_precision>
`timescale 100 ns / 10 ns

module secuencia_con_tono_tb();

//-- Simulation time: 1us (10 * 100ns)
parameter DURATION = 10;

//-- Clock signal. It is not used in this simulation
reg clk_test;
wire clk3_test;
wire [2:0] bus_salida;

//wire [3:0] count_test;

//-- Instantiate the unit to test
secuencia_con_tono UUT (
         .clk(clk_test),
         .clk3(clk3_test),
         .bus_salida(bus_salida_test)
);

always #1 clk_test = ~clk_test;



initial begin
    //-- File were to store the simulation results
  $dumpfile(`DUMPSTR(`VCD_OUTPUT));
  $dumpvars(0, secuencia_con_tono_tb);
  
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
   clk_test = 0;
   //clk2_test = 0;
  #16000000;
  $finish;
end




endmodule
