// Code your testbench here
// or browse Examples
module tb;
  reg t,clk,qn;
  wire q;
  
  tff tff_inst(t,qn,clk,q);
  
  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  
  initial 
    begin
      t = 0 ; qn = 0;
      #10 t = 1 ; qn = 0;
      #10 t = 0 ; qn = 1;
      #10 t = 1 ; qn = 1;
      #10 $finish();
    end
  initial
    begin
      $monitor("t = %b  qn = %b clk = %b q = %b",t,qn,clk,q);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
