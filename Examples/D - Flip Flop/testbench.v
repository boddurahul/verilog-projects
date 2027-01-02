// Code your testbench here
// or browse Examples
module tb;
  reg d,clk,rst;
  wire q;
  
  dff dff_inst(d,clk,rst,q);
  
  initial
    begin
      clk = 0;
      forever #5 clk =  ~clk;
    end
  
  initial 
    begin
      rst = 0;
      d = 0;
      
      #10 rst = 1;
      #5  d = 1;
      #10 d = 0;
      #15 d = 1;
      
      #10 rst = 0;
      
    end
  initial
    begin
      $dumpfile("dump.vcd"); $dumpvars;
    end
endmodule
