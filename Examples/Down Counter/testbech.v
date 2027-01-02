// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst;
  wire[3:0] count;

  downcounter down_inst(clk,rst,count);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  initial
    begin
      rst = 1;
      #10;
      rst = 0;
      #60;
      $finish;
    end
  initial
    begin
      $monitor("time = %0t count = %d",$time,count);
    end
endmodule
