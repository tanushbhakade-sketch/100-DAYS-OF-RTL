//Dataflow Modeling 
`timescale 1ns / 1ps

module HA(S, C, A, B);
    input A, B;
    output S, C;

    assign S = A ^ B;
    assign C = A & B;
endmodule

/*
// Behavioral Modelling
module HA_bh(S, C, A, B);
    input A, B;
    output reg S, C;

    always @(A, B)
    begin
        S = A ^ B;
        C = A & B;
    end
endmodule
*/

/*
// Gate-level Modelling
module HA_gate(A, B, S, C);
    input A, B;
    output S, C;

    xor (S, A, B);
    and (C, A, B);
endmodule
*/

