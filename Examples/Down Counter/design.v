module downcounter(input clk,rst, output reg[3:0] count);

  always @(posedge clk,rst)
    begin
      if(rst)
        count <= 8;
      else
        count <= count - 1;
    end
endmodule
