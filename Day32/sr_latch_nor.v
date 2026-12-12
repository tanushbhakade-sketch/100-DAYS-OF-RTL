`timescale 1ns / 100ps

module sr_nor(
    input S,
    input R,
    output Q,
    output Qbar
    );
    nor n1(Qbar, Q, S);
    nor n2(Q, Qbar, R);
endmodule
