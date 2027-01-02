// Code your design here
//tc = terminal count
module bcdcounter(input clk,rst, output reg[4:0]count, output tc);
  always@(posedge clk)
    begin
      if(rst)
        count <= 0;
      else if(count == 9)
        count <= 0;
      else
        count <= count+1;
    end
  assign tc = (count == 9);
endmodule
  
