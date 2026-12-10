`timescale 1ns / 100ps

module tb_mux;

parameter M=4;
parameter N=2;
wire y;
reg[M-1:0]I;
reg[N-1:0]sel;

mux #(.N(N) , .M(M))dut(.f(y), .I(I), .sel(sel));

initial 
begin sel=0; I=0; 
#3200 $finish;
 end


    always #50 sel = sel + 1;


    always #200 I = I + 1;


endmodule
