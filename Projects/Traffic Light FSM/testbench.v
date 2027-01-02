// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst;
  wire red,yellow,green;

  traffic_light traffic_inst(clk,rst,red,yellow,green);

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
      
        #610;

        #60;
      
        #610;
      
        $finish;
    end
  
   initial
    begin
     $monitor("Time=%0t RED=%b YELLOW=%b GREEN=%b",$time,red,yellow,green);
    end
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
endmodule
