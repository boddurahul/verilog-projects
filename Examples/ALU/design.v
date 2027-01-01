// Code your design here
module arthematic(input[2:0]a,b, output[2:0]add,sub,mul,bit_and,bit_or,bit_xor,bit_xnor,logical_shift);
  
  assign add = a+b;
  assign sub = a-b;
  assign mul = a*b;
  assign bit_and = a&b;
  assign bit_or = a|b;
  assign bit_xor = a^b;
  assign bit_xnor = ~(a^b);
  assign logical_shift = 2'b010<<a;
  
  
endmodule
