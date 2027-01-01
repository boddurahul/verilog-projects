module halfadder(input a,b, output sum,carry);
  assign sum = a^b;
  assign carry = a&b;
endmodule

module fulladder(input a,b,c, output sum,carry);
  assign sum = a^b^c;
  assign carry = (a&b)+(b&c)+(c&a);
endmodule
