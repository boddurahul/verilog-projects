

module binary_grey(input[4:0]binary, output[4:0]grey);
  assign grey[4] = binary[4];
  assign grey[3] = binary[4]^binary[3];
  assign grey[2] = binary[3]^binary[2];
  assign grey[1] = binary[2]^binary[1];
  assign grey[0] = binary[1]^binary[0];
endmodule
