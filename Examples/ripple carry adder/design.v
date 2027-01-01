// Code your design here
module fulladder(input a,b,c, output sum,carry);
  assign sum = a^b^c;
  assign carry = (a&b)|(b&c)|(c&a);
endmodule

module fulladder1(input[3:0]a,b, output[0:3]sum,cout);
  wire c1,c2,c3;
  fulladder FA_0(a[0],b[0],1'b1,sum[0],c1);
  fulladder FA_1(a[1],b[1],c1,sum[1],c2);
  fulladder FA_2(a[2],b[3],c2,sum[2],c3);
  fulladder FA_3(a[3],b[3],c3,sum[3],cout);  
endmodule
