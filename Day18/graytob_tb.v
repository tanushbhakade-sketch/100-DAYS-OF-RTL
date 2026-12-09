`timescale 1ns / 100ps
module tb;
reg [3:0] g; wire [3:0] b;
graytob DUT(.gray(g), .bout(b));
initial
begin
g = 4'b1010; #10;
g = 4'b1000; #10;
g = 4'b1001; #10;
g = 4'b1111; #10;
g = 4'b0000; #10;
$finish;
end

endmodule
