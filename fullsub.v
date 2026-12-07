module halfs(a,b,diff,bout);
input a,b;
output diff,bout;

assign diff = a^b;
assign bout = ~a&b;
endmodule

module fsub(a,b,c,diff,bout);

input a,b,c;
output diff,bout;
wire w1,w2;
halfs s1(a,b,w1,w2);
halfs s2(w1,c,diff,w3);
assign bout = w2 | w3;
endmodule