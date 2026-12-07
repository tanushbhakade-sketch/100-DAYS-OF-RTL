`timescale 1ns/100ps
module adder_4_bit(a,b,cin,sum,cout);

input [3:0] a,b;
input cin;
wire c1,c2,c3;
output cout;
output [3:0] sum;

FA s1(a[0],b[0],cin,sum[0],c1);
FA s2(a[1],b[1],c1,sum[1],c2);
FA s3(a[2],b[2],c2,sum[2],c3);
FA s4(a[3],b[3],c3,sum[3],cout);
endmodule

module FA(A,B,D,S,C);

input A,B,D;
output S,C;
wire w1,w2,w3;

xor(S,A,B,D);
and(w1,A,B);
xor(w2,A,B);
and(w3,D,w2);
or(C,w3,w1);
endmodule
