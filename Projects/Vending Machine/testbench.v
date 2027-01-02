// Code your testbench here
// or browse Examples

module tb;

    reg clk,rst,c5,c10;
    wire dispense;

    vending vending_inst(clk,rst,c5,c10,dispense);

    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    initial
    begin
        rst = 1;
        c5 = 0;
        c10 = 0;

        #10 rst = 0;

        // Insert 5 rupees
        #10 c5 = 1;
        #10 c5 = 0;

        // Insert 5 rupees
        #10 c5 = 1;
        #10 c5 = 0;

        // Insert 5 rupees 
        #10 c5 = 1;
        #10 c5 = 0;

        // Wait
        #20;

        // Insert 10 rupees
        c10 = 1;
        #10 c10 = 0;

        // Insert 5 rupees
        #10 c5 = 1;
        #10 c5 = 0;

        #20 $finish;
    end

  initial
    begin
   $monitor("Time=%0t | C5=%b C10=%b | Dispense=%b",$time,c5,c10,dispense);
    end
  

endmodule
