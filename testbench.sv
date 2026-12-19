// Code your testbench here
// or browse Examples
/*module tb;
  reg [3:0] a;
  wire [2:0] y;

  evenparity even_inst(a,y);

  initial
  begin
    a = 4'b0111;
    #10;
    $display("y = %d", y);
  end
endmodule*/

module tb;

 reg [3:0] a;
 wire even,odd;

  evenorodd inst(a,even,odd);

 initial
  begin
    $monitor("a=%b Even=%b Odd=%b",a,even,odd);

    a = 4'b1010;
    #10 a = 4'b1011;
    #10 a = 4'b1100;
  end

endmodule