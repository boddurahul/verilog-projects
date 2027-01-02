// Code your testbench here
// or browse Examples
module tb;
  reg rst,clk;
  wire[3:0] rout;
  
  ring rings_inst(rst,clk,rout);
  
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
      #70;
      $finish();
      
    end
  initial 
    begin
      $monitor("time = %0t  rout = %b",$time,rout);
    end
endmodule
