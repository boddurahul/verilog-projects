// Code your design here
module clk24hrs(input clk,rst, output[5:0]sec,min,hrs,output reg AM,PM);
  reg[5:0] sec_r,sec_next;
  reg[5:0] min_r,min_next;
  reg[5:0] hrs_r,hrs_next;
  assign sec = sec_r;
  assign min = min_r;
  assign hrs = hrs_r;
  always@*
    begin
      if(sec == 59)
        sec_next = 0;
      else
        begin
          sec_next = sec_r+1;
        end
    end
  always@ (posedge clk,rst)
    begin
      if(rst)
        begin
          sec_r <= 0;
          min_r <= 0;
          hrs_r <= 0;
        end
      else
        begin
          sec_r = sec_next;
          min_r = min_next;
          hrs_r = hrs_next;
        end
    end
  always@*
    begin
      if(min == 59 && sec == 59)
        min_next = 0;
      else
        begin
          if(sec_r == 59)
            min_next = min_r + 1;
          else
            min_next = min_r;
        end
    end
  always@*
    begin
      if(hrs == 24 && min_r == 59 && sec_r == 59)
        hrs_next = 0;
      else
        begin
            if(min_r == 59 && sec_r == 59)
              hrs_next = hrs_r + 1;
              else
                hrs_next = hrs_r;
        end
    end
  always@*
    begin
      if(hrs_r >= 12)
        PM = 1;
      else
        PM = 0;
        
    end
  

endmodule