`timescale 1ns / 100ps

module bcd_adder(
    input [3:0] a, b,
    input cin,
    output [4:0] sum,
    output cout
    );
    reg cout_temp;
    reg [4:0] sum_temp;

    always @(*)
    begin
        sum_temp = a + b + cin;
        if (sum_temp > 9)
        begin
            sum_temp = sum_temp + 6;
            cout_temp = 1;
        end
        else
        begin
            sum_temp = sum_temp[3:0];
            cout_temp = sum_temp[4];
        end
    end

    assign sum = sum_temp;
    assign cout = cout_temp;
endmodule