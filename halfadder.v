//Dataflow Modeling 
module HA(S,C,A,B);

input A,B;
output S,C;

assign S = A ^ B;
assign C = A&B;

endmodule

/*//Behavorial Modeling
module HA_bh(S,C,A,B);

input A,B;
output reg S,C;

always @(A,B) //Executes whenever the inputs change, and executed atleast once when the always block is initialised
begin
    S = A ^ B;
    C = A&B;
end   
endmodule*/

/*//Gate level 
module HA_gate(A,B,S,C);
input A,B;
output S,C;

xor(S,A,B);
and (C,A,B);
endmodule
*/
