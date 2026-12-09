`timescale 1ns / 100ps

module tb;
reg [3:0] a,b;
reg cin;
wire cout;
wire [3:0] S;
wire [4:0] out;

adder_look_ahead DUT(.A(a), .B(b), .cin(cin), .cout(cout), .S(S), .out(out));

initial
begin
a=4'b1000; b=4'b1000; cin=1'b1; #10
a=4'b1100; b=4'b0010; cin=1'b1; #10
a=4'b0100; b=4'b0111; cin=1'b0; #10
a=4'b1111; b=4'b1100; cin=1'b1; #10
a=4'b1111; b=4'b1111; cin=1'b1; #10
$finish;
end
endmodule
