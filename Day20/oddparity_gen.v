`timescale 1ns / 100ps

module oddparity_gen(
    input [3:0] in,
    output out
    );
    assign out  = ~(in[0]^in[1]^in[2]^in[3]);
endmodule
