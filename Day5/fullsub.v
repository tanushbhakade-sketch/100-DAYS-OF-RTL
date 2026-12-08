module halfs(a,b,diff,bout);
input a,b;
output diff,bout;

assign diff = a^b;
assign bout = ~a&b;
endmodule

module fsub(a,b,c,diff,bout);

input a,b,c;
output diff,bout;
wire w1,w2,w3;
halfs s1(a,b,w1,w2);
halfs s2(w1,c,diff,w3);
assign bout = w2 | w3;
endmodule

/*Dataflow modeling
module fullsub(input a,b,c, output diff,bout);

assign diff = a^b^c;
assign bout = (~a&b) | (c&(~(a^b)));
endmodule
*/

/* Gate level Modeling
module fullsub(input a,b,c, output diff,bout);

wire not_a,w1,w2,w3;
not(not_a, a);
xor(diff, a,b,c);
xor(w1, not_a,b);
and(w2,not_a,b);
and(w3, w1,c);
or(bout,w3,w2);
endmodule

*/

/*Behavorial Modeling
module fullsub(input a,b,c, output reg diff,bout);

always@(*)
begin
diff = a^b^c;
bout  = ~a&b | (c&(~(a^b)));
end
endmodule
*/