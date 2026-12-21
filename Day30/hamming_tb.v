`timescale 100ns/1ps

module tb;

  reg [3:0] in;
  wire [6:0] out;
  wire [3:0] data_out;
  wire [2:0] epos;
  wire [6:0] correct;
  wire errorflag;

  hamming_encoder DUT(.d_in(in), .d_out(out));
  hamming_decoder DUT2(.rx_in(out), .rx_out(data_out), .error_pos(epos), .error_flag(errorflag), .corrected_code(correct));

  initial begin
    in = 4'b1101;
    #1;
    $display("The output of data_out is: %b", out);
    #10;
    $display("The value of error position is: %b", epos);
    #10;
    $display("The output is: %b", data_out);
    #10;
    $display("The corrected code  is: %b", correct);
    $finish;
  end
endmodule
