// Code your design here
module fullsub(input a,b,c, output d,cout);
  
  wire w1,w2,w3,w4;
  
  not n1(abar,a);
  not n2(bbar,b);
  
  xor x1(w1,a,b);
  xor x2(d,w1,c);
  
  xnor x3(w2,abar,bbar);
  
  and a1(w3,w2,c);
  and a2(w4,abar,b);
  
  or o2(cout,w3,w4);
  
endmodule
