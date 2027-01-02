// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst;
  wire[4:0] count;
  wire tc;
  
  bcdcounter bcd_inst(clk,rst,count,tc);
  
  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  
  initial 
    begin
      rst = 1;
      #10
      rst = 0;
      #140; 
      $finish();
    end
  initial
    begin
      $monitor("time = %t  count = %d  tc = %d", $time,count,tc);
    end
endmodule
