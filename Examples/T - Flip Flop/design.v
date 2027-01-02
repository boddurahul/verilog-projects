// Code your design here
module tff(input t,qn,clk, output reg q);
  always@(posedge clk)
    begin
      q <= (~t & qn) | (t & ~qn);
    end
endmodule
