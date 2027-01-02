// Code your design here
module mealy(input clk,rst,in, output reg q);
  reg[2:0] state, n_state;
  parameter s0 = 0, s1 = 1, s2 = 2 ,s3 = 3;
  always@(*)
    begin
      case(state)
        s0 : begin
          if(in == 1)
            n_state = s1;
          else
            n_state = s0;
        end
        s1 : begin
          if(in == 1)
            n_state = s1;
          else 
            n_state = s2;
        end
        s2 : begin
          if(in == 1)
            n_state = s3;
          else 
            n_state = s0;
        end
          s3 : begin
            if(in == 1)
              n_state = s1;
            else
              n_state = s0;
          end
      endcase
    end
  always@(*)
    begin
      if(state == s3)
        q <= 1;
      else
        q <= 0;
    end   
  always@(posedge clk,rst)
    begin
      if(rst)
        state = s0;
      else
        state = n_state;
    end
endmodule
    
