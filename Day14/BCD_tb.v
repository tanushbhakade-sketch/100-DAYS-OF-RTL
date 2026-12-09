`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 11:17:45
// Design Name: 
// Module Name: BCD_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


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
