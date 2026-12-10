`timescale 1ns / 100ps
 
module tb;
reg [3:0]b; wire [3:0] x;

bcd_XS3 DUT (.bcd(b), .xs3(x));

initial
begin
b = 4'b0000; #10;
b = 4'b0001; #10;
b = 4'b0010; #10;
b = 4'b0011; #10;
b = 4'b0100; #10;
b = 4'b0101; #10;
b = 4'b0110; #10;
b = 4'b0111; #10;
b = 4'b1000; #10;
b = 4'b1001; #10;
$finish;
end
endmodule
