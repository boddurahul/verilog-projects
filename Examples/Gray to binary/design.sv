
module grey_binary(input[4:0]grey, output[4:0]binary);
  assign binary[4] = grey[4];
  assign binary[3] = binary[4]^grey[3];
  assign binary[2] = binary[3]^grey[2];
  assign binary[1] = binary[2]^grey[1];
  assign binary[0] = binary[1]^grey[0];
endmodule
