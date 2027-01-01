// Code your testbench here
// or browse Examples
module tb;
  reg[0:7] a;
  reg en;
  wire[0:2] y;
  
  priorityen priority_inst(a,en,y);
  
  initial 
    begin
      $monitor("a = %b , en = %b , y = %b",a,en,y);
      
      en = 1;
      #10;
      	  a = 8'b00000001;
      #10 a = 8'b00000010;
      #10 a = 8'b00000100;
      #10 a = 8'b00001000;
      #10 a = 8'b00010000;
      #10 a = 8'b00100000;
      #10 a = 8'b01000000;
      #10 a = 8'b10000000;
      #10;
      
      en = 0;#10;
    end
  
endmodule
