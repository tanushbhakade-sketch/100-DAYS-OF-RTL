//Dataflow
/*module full_data(A,B,D,S,C);
input A,B,D;
output S,C;

assign S = A^B^D;
assign C = (A & B) | (D & (A ^ B));

endmodule*/

//Gate level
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

/*//Behavorial
module FA_b(A,B,D,S,C);

input A,B,D;
output reg S,C;

always @(A,B,D)
begin
    S = A^B^D;
    C = ((A&B) | (D&(A^B)));
end

endmodule
//always @(*) or always @*. This automatically creates a sensitivity list containing all variables read inside the block, 
//preventing accidental simulation mismatches if you ever update the logic and forget to add a new input to the list.
*/

