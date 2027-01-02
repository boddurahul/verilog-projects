module jk(input j,k,clk, output reg q);
  always@(posedge clk)
    begin
      q <= (~k & q) | (j & ~q);
    end
endmodule
