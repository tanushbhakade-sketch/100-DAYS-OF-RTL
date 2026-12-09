`timescale 1ns / 100ps
module tb;
reg in,en; wire out;

tristate_inverter DUT (en,in,out);

initial
begin
in=0; en=0; #10
in=1; en=0; #10
in=0; en=1; #10
in=1; en=1; #10;
$finish;
end
endmodule