// Code your testbench here
// or browse Examples
module tb;
  reg a,b,c;
  wire d,cout;
  
  fullsub fullsubtractor_inst(a,b,c,d,cout);
  
  initial 
    begin
      
      $display("  a    b   c  | d   cout   ");
      $display("-----------------------------");
      
      $monitor(" %2d   %2d   %2d | %2d   %2d",a,b,c,d,cout);
      
      	  a = 0; b = 0; c = 0;
      #10 a = 0; b = 0; c = 1;
      #10 a = 0; b = 1; c = 0;
      #10 a = 0; b = 1; c = 1;
      #10 a = 1; b = 0; c = 0;
      #10 a = 1; b = 0; c = 1;
      #10 a = 1; b = 1; c = 0;
      #10 a = 1; b = 1; c = 1;

      
      
    end
endmodule
