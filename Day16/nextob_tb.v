`timescale 1ns / 100ps

module tb;
reg [15:0] in; wire [3:0] out;
hextob DUT(in,out);

initial
begin
in = 16'h0000; #10;
in = 16'h0002; #10;
in = 16'h0040; #10;
in = 16'h8000; #10;
$finish;
end

endmodule
