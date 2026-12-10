`timescale 1ns / 100ps


module mux (I,sel,f);
input [M-1:0] I;
input [N-1:0] sel;
output reg f;
parameter M = 4;
parameter N = 2;

always @(sel or I)
f = I[sel];

endmodule

