// Code your testbench here
// or browse Examples
module tb;
  reg[3:0] a,b;
  wire gt,lt,eq;
  
  comperator com_inst(a,b,gt,lt,eq);
  
  initial 
    begin
      a = 4'b0101;
      b = 4'b1011;
      #10;
      $display("a = %b , b = %b |, value is grater - %b , value is lessthan - %b , vaue is equal - %b",a,b,gt,lt,eq);
    end
endmodule
