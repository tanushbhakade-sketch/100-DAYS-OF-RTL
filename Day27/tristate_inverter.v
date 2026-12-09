`timescale 1ns / 100ps

module tristate_inverter(
    input en,
    input in,
    output out
    );
    assign out  = en ? (~in) : (1'bz);
endmodule
