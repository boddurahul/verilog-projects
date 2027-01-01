// Code your testbench here
// or browse Examples
module tb;
  reg[0:7]d;
  reg[0:2]s;
  wire y;
  
  mux1 mux1_inst(d,s,y);
  initial 
    begin
      d = 8'b10101010;
    $monitor("s=%b y=%b",s,y);
    s = 3'b000; #10;
    s = 3'b001; #10;
    s = 3'b010; #10;
    s = 3'b011; #10;
    s = 3'b100; #10;
    s = 3'b101; #10;
    s = 3'b110; #10;
    s = 3'b111; #10;
    $finish();
    end
endmodule
