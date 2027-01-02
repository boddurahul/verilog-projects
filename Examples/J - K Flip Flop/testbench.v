// Code your testbench here
// or browse Examples
module tb;
  reg j,k,clk;
  wire q;
  
  jk jk_inst(j,k,clk,q);
  
  initial 
    begin
      clk = 0;
      forever clk = #5 ~clk;
    end
  initial 
    begin
      j = 0 ; k = 1 ;
      #10 j = 1 ; k = 1;
      #10 j = 0 ; k = 0;
      #10 j = 1 ; k = 0;
      #10 $finish;
    end
  initial
    begin
      $monitor("j = %b , k = %b , clk = %b , q = %b ", j,k,clk,q);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
