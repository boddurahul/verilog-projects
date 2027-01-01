// Code your testbench here
// or browse Examples
module tb;
  reg j,k,clk;
  wire q,qn;
  
  masterslave mater_inst(j,k,clk,q,qn);
  
  always #5 clk = ~clk;
  
  initial
    begin
      clk=0;
      j = 0 ; k = 0;
      #10 j = 0 ; k = 1;
      #10 j = 1 ; k = 0;
      #10 j = 1 ; k = 1;
      #10 $finish();
    end
  initial
    begin
      $monitor("clk = %b , j = %b , k = %b , q = %b , qn = %b",clk,j,k,q,qn);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
