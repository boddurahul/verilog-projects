
module tb;
  reg[4:0] grey;
  wire[4:0] binary;
  
  grey_binary gb_inst(grey,binary);
  
  initial 
    begin
      grey = 4'b01010;
      #5;
      $display("grey to binary code is - %b",binary);
    end
endmodule
