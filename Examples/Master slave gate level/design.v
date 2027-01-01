// Code your design here
module masterslave(input j,k,clk, output q,qn);
  
  wire w1,w2,w3,w4,clkbar;
  wire s,r;
  
  not n1(clkbar,clk);
  
  nand n2(w1,qn,j,clk);
  nand n3(w2,clk,k,q);
  
  nand n4(s,w1,r);
  nand n5(r,w2,s);
  
  nand n6(w3,s,clkbar);
  nand n7(w4,r,clkbar);
  
  nand n8(q,w3,qn);
  nand n9(qn,w4,q);
  
endmodule
