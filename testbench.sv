module tb;
  reg clk = 0;
  reg rst;
  wire [5:0] sec, min , hrs;
  clk24hrs clk_inst(clk, rst, sec, min , hrs , AM ,PM);
  always #5 clk = ~clk;
  initial begin
    rst = 1;
    @(posedge clk);
    rst = 0;
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
  end
  initial begin
    repeat(100000) @(posedge clk);
    $finish();
  end
endmodule
  
  