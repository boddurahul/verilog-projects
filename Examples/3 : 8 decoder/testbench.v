
// Code your testbench here
// or browse Examples
module  tb;
  reg[2:0]a;
  reg en;
  wire[7:0] y;
  
  decoder decoder_inst(a,en,y);
  
  initial
    begin
      $monitor("a = %b , y = %b ",a,y);
      en = 0;
      a = 3'b000 ;
      #10 a = 3'b001 ;
      #10 a = 3'b010 ;
      #10 a = 3'b011 ;
      #10 a = 3'b100 ;
      #10 a = 3'b101 ;
      #10 a = 3'b110 ;
      #10 a = 3'b111 ;
      #10;
      en = 1; #10;
      

    end
endmodule
