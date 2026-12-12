`timescale 1ns / 100ps

module sr_nand(
    input S,
    input R,
    output Q,
    output Qbar
    );
    nand n1(Qbar, R, Q);
    nand n2(Q, Qbar, S);
endmodule
