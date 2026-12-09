module penc(i,f);
input [3:0] i;
output [1:0] f; // assign statement logic comes form the truth table
assign f[1]= i[2]|i[3];
assign f[0]=i[3]|((~i[2])&i[1]);
endmodule
