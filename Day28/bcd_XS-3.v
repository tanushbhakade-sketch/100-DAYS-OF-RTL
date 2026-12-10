`timescale 1ns / 100ps

module bcd_XS3(
    input [3:0] bcd,
    output [3:0] xs3
    );
    
    assign xs3[3] = bcd[3] |(bcd[2]&bcd[1])| (bcd[2]&bcd[0]);
    assign xs3[2] = (~bcd[2]&bcd[0])|(~bcd[2]&bcd[1])|(bcd[2]&~bcd[1]&~bcd[0]);
    assign xs3[1] = (bcd[1]&bcd[0])|(~bcd[1]&~bcd[0]);
    assign xs3[0] = ~bcd[0];
endmodule
