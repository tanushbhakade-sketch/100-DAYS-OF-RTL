module hamming_encoder(input [3:0] d_in, output [6:0] d_out);

  wire p1,p2,p4;
  wire d3,d5,d6,d7;

  assign d3 = d_in[0];
  assign d5 = d_in[1];
  assign d6 = d_in[2];
  assign d7 = d_in[3];

  assign p1 = d3^d5^d7;

  assign p2 = d3^d6^d7;

  assign p3 = d5^d6^d7;

endmodule


  

  
  
  
