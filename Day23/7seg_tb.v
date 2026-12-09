`timescale 1ns / 100ps

module tb;

reg [3:0] d; wire [6:0] s;

seg_7 DUT (.digit(d),.seg(s));
initial
begin
d = 4'b0000; #10;
d = 4'b0010; #10;
d = 4'b0100; #10;
d = 4'b1001; #10;
$finish;
end
endmodule
