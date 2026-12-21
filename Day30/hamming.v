module hamming_encoder(input [3:0] d_in, output [6:0] d_out);

  wire p1, p2, p4;
  wire d3, d5, d6, d7;

  assign d3 = d_in[0];
  assign d5 = d_in[1];
  assign d6 = d_in[2];
  assign d7 = d_in[3];

  assign p1 = d3 ^ d5 ^ d7;
  assign p2 = d3 ^ d6 ^ d7;
  assign p4 = d5 ^ d6 ^ d7;

  assign d_out = {d7, d6, d5, p4, d3, p2, p1};

endmodule

module hamming_decoder(input [6:0] rx_in, output [3:0] rx_out, output [2:0] error_pos, output error_flag, output [6:0] corrected_code);

  wire d3, d5, d6, d7;
  wire p1, p2, p4;

  wire s1, s2, s3;
  wire [2:0] syndrome;

  assign {d7, d6, d5, p4, d3, p2, p1} = rx_in;

  assign s1 = p1 ^ d3 ^ d5 ^ d7;
  assign s2 = p2 ^ d3 ^ d6 ^ d7;
  assign s3 = p4 ^ d5 ^ d6 ^ d7;

  assign syndrome = {s3, s2, s1};
  assign error_pos = syndrome;
  assign error_flag = |syndrome;

  reg [6:0] corrected;

  always @(*) begin
    corrected = rx_in;
    case (syndrome)
      3'b000: corrected = rx_in;
      3'b001: corrected = rx_in ^ 7'b0000001;
      3'b010: corrected = rx_in ^ 7'b0000010;
      3'b011: corrected = rx_in ^ 7'b0000100;
      3'b100: corrected = rx_in ^ 7'b0001000;
      3'b101: corrected = rx_in ^ 7'b0010000;
      3'b110: corrected = rx_in ^ 7'b0100000;
      3'b111: corrected = rx_in ^ 7'b1000000;
      default: corrected = rx_in;
    endcase
  end

  assign corrected_code = corrected;

  assign rx_out[0] = corrected[2];
  assign rx_out[1] = corrected[4];
  assign rx_out[2] = corrected[5];
  assign rx_out[3] = corrected[6];

endmodule
