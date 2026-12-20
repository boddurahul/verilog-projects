// Code your design here
/*module evenparity(input [3:0] a, output [2:0] y);
  assign y = a[3] + a[2] + a[1] + a[0];
endmodule*/

module evenorodd(input[3:0]a, output odd,even);
  assign even = ^a;
  assign odd = ~^a;
endmodule