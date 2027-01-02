// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst,sin;
  wire[7:0] pout;
  
  sipo sipo_inst(clk,rst,sin,pout);
  
  initial
    begin
      clk = 0;
      forever clk = ~clk;
    end
  
  initial
    begin
      rst = 1;
      sin = 0;
      #10 rst = 0;
      #10 sin = 1;
      #10 sin = 0;
      #10 sin = 1;
      #10 sin = 1;
      #10 sin = 1;
      #10 sin = 1;
      #10 sin = 1;
      #10 $finish();
    end
  initial
    begin
      $monitor("time = %0t  pout = %b",$time,pout);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
