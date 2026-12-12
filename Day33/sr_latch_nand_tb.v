`timescale 1ns / 100ps

module tb();

reg S,R; wire Q, Qbar;
sr_nand DUT(S,R,Q,Qbar);

initial
begin
S = 0; R = 0; #10;
S = 1; R = 1; #10;
S = 1; R = 0; #10;
S = 0; R = 1; #10;
$finish;
end
endmodule
