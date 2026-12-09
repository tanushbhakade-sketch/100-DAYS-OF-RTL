`timescale 1ns / 100ps

module tb;
reg in,en; wire out;
tristate_buffer DUT (in,en,out);

initial
begin
en = 1;
in = 1'b1; #10;
in = 1'b0; #10;
en = 0;
in = 1'b0; #10;
in = 1'b1; #10;

$finish;
end

endmodule
