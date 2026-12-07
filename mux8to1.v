module mux8to1(I,sel,f);
input [7:0] I;
input [2:0] sel;
output reg f;

always @(sel)
begin
case(sel)
3'b000 : f = I[0];
3'b001 : f = I[1];
3'b010 : f = I[2];
3'b011 : f = I[3];
3'b100 : f = I[4];
3'b101 : f = I[5];
3'b110 : f = I[6];
3'b111 : f = I[7];
default: f = 0;
endcase
end
endmodule

