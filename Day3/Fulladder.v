`timescale 1ns / 100ps
//Dataflow
/*module full_data(A,B,Cin,S,C);
input A,B,Cin;
output S,C;

assign S = A^B^Cin;
assign C = (A & B) | (Cin & (A ^ B));

endmodule*/

//Gate level
module FA(A,B,Cin,S,C);

input A,B,Cin;
output S,C;
wire w1,w2,w3;

xor(S,A,B,Cin);
and(w1,A,B);
xor(w2,A,B);
and(w3,Cin,w2);
or(C,w3,w1);
endmodule

/*//Behavorial
module FA_b(A,B,Cin,S,C);

input A,B,Cin;
output reg S,C;

always @(A,B,Cin)
begin
    S = A^B^Cin;
    C = ((A&B) | (Cin&(A^B)));
end

endmodule
//always @(*) or always @*. This automatically creates a sensitivity list containing all variables read inside the block, 
//preventing accidental simulation mismatches if you ever update the logic and forget to add a new input to the list.
*/

