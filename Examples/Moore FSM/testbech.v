// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst,in;
  wire[2:0] q;
  
  always #5 clk = ~clk;
  
  moore moore_inst(clk,rst,in,q);
  
  initial
    begin
      clk = 0;
      rst = 1;
      #10 rst = 0;
      
      #10 in = 1;
      #10 in = 0;
      #10 in = 1;
      #10 in = 1;
      #10 $finish();
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
