// Code your testbench here
// or browse Examples
module tb;
  reg[2:0]a,b;
  wire[2:0]add,sub,mul,bit_and,bit_or,bit_xor,bit_xnor,logical_shift;
  
  arthematic arth_inst(a,b,add,sub,mul,bit_and,bit_or,bit_xor,bit_xnor,logical_shift);
  
  initial 
    begin
      a = 2'b010;
      b = 2'b001;
      #10;
      $display("a = %d b = %d addition = %d subtraction = %d  multiplication = %d and = %b or = %b xor = %b xnor = %b logical shift = %b",a,b,add,sub,mul,bit_and,bit_or,bit_xor,bit_xnor,logical_shift);
      
    end
endmodule
