module sipo(input clk,rst,sin, output reg[7:0]pout);
  reg q0,q1,q2,q3,q4,q5,q6,q7;
  always@(posedge clk)
    begin
      if(rst)
        begin
        	q0 <= 0;
      		q1 <= 0;
      		q2 <= 0;
      		q3 <= 0;
      		q4 <= 0;
      		q5 <= 0;
      		q6 <= 0;
      		q7 <= 0;
        end
      else
        begin
        	q0 <= sin;
      		q1 <= q0;
      		q2 <= q1;
      		q3 <= q2;
      		q4 <= q3;
      		q5 <= q4;
      		q6 <= q5;
      		q7 <= q6;
        end
    end
  assign pout = {q0,q1,q2,q3,q4,q5,q6,q7};
endmodule
