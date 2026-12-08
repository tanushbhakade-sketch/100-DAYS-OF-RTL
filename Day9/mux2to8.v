module mux2to1(s,i,f);

input s;
input [1:0] i;
output f;

assign f = (~s&i[0]) | (s&i[1]);
endmodule

module mux8_2(I,f,sel);

input [7:0] I;
input [2:0] sel;
output f;
wire [5:0] w;

mux2to1 s1 (sel[0], I[1:0], w[0]);
mux2to1 s2 (sel[0], I[3:2], w[1]);
mux2to1 s3 (sel[0], I[5:4], w[2]);
mux2to1 s4 (sel[0], I[7:6], w[3]);
mux2to1 s5 (sel[1], w[1:0], w[4]);
mux2to1 s6 (sel[1], w[3:2], w[5]);
mux2to1 s7 (sel[2], w[5:4], f);
endmodule

