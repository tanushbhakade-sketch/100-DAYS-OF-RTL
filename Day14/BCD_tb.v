`timescale 1ns / 1ps

module tb;
reg [9:0] i; wire [3:0] f;
dectoBCD DUT(.in(i), .out(f));
initial
begin
i = 10'b0000000000;#10
i = 10'b0000000100; #10
i = 10'b1000000000; #10
i = 10'b0000100000; #10
i = 10'b0000001010; #10
$finish;
end

endmodule
