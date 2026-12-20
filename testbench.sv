// Code your testbench here
// or browse Examples
/*module tb;
  reg[4:0] grey;
  wire[4:0] binary;
  
  grey_binary gb_inst(grey,binary);
  
  initial 
    begin
      grey = 4'b01010;
      #5;
      $display("grey to binary code is - %b",binary);
    end
endmodule*/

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