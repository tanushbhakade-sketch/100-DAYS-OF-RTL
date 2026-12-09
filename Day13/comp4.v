module comp_4bit(a,b,gt,lt,eq);

input [3:0] a,b;
output lt,eq,gt;

assign gt = (a>b);
assign lt = (a<b);
assign eq = (a==b);

endmodule