// Code your testbench here
// or browse Examples
module tb;
  reg[3:0] a,b,c;
  wire[0:3] sum;
  wire cout;
  fulladder1 fulladder_inst(a,b,sum,cout);
  initial begin
    	a=4'b0000; b=4'b0000;
    #10 a=4'b0101; b=4'b0011;
    #10 a=4'b1010; b=4'b0101;
    #10 a=4'b1111; b=4'b0001;
    #10 a=4'b1111; b=4'b1111;  
  end
  initial 
    begin
      $monitor($time," a = %b , b = %b , sum - %b , cout - %b ",a,b,sum,cout);
    end
endmodule
