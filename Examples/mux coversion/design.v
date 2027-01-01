// Code your design here
module mux(input a,b,s, output y);
  assign y = s ? a : b;
endmodule

module mux1(input[0:7] d,input[0:2]s, output y);
  wire w1,w2,w3,w4,w5,w6;
  
  mux m1(d[0],d[1],s[0],w1);
  mux m2(d[2],d[3],s[0],w2);
  mux m3(d[4],d[5],s[0],w3);
  mux m4(d[6],d[7],s[0],w4);
  
  mux m5(w1,w2,s[1],w5);
  mux m6(w3,w4,s[1],w6);
  
  mux m7(w5,w6,s[3],y);
  
endmodule
