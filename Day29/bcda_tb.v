`timescale 1ns / 100ps

module tb;

reg [3:0] a,b;
reg cin;
wire cout;
wire [3:0] sum;

bcd_adder DUT(a,b,cin,sum,cout);
initial
begin
cin = 1'b1;
a = 4'b0000; b = 4'b1001; #10;
a = 4'b0110; b = 4'b1100; #10;
cin = 1'b0;
a = 4'b0001; b = 4'b0010; #10;
a = 4'b0011; b = 4'b0110; #10;
$finish;
end
endmodule