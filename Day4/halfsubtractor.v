`timescale 1ns/100ps

// Dataflow modeling (Active)
module halfs_data(a, b, diff, bout);
    input a, b;
    output diff, bout;

    assign diff = a ^ b;
    assign bout = ~a & b;
endmodule

/*
// Behavioral modeling
module halfs_bhv(a, b, diff, bout);
    input a, b;
    output reg diff, bout;

    always @(*) begin
        diff = a ^ b;
        bout = ~a & b;
    end
endmodule
*/

/*
// Gate-level modeling
module halfs_gate(a, b, diff, bout);
    input a, b;
    output diff, bout;
    wire a_bar;

    not n1(a_bar, a);
    xor x1(diff, a, b);
    and a1(bout, a_bar, b);
endmodule
*/