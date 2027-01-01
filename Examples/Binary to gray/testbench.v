
module tb;
  reg[4:0] binary ;
  wire[4:0] grey;

  binary_grey gb_inst(binary,grey);
  
  initial 
    begin
      binary = 4'b01010;
      #5;
      $display(" binary to gray code is - %b",grey);
    end
endmodule
