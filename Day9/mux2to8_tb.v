module testbench;

reg [7:0] I;
reg [2:0] sel;
wire f;

mux8_2 DUT(.I(I), .sel(sel), .f(f));

initial 
begin
   /* $dumpfile("mux2to8.vcd");
    $dumpvars(0, testbench); for ICARUS Verilog users*/
I=8'b10101010;
sel=3'b000; #10
sel=3'b001; #10
sel=3'b010; #10
sel=3'b011; #10
sel=3'b100; #10
sel=3'b101; #10
sel=3'b110; #10
sel=3'b111; #10
I=8'b11110000; 
sel=3'b000; #10
sel=3'b001; #10
sel=3'b010; #10
sel=3'b011; #10
sel=3'b100; #10
sel=3'b101; #10
sel=3'b110; #10
sel=3'b111; #10
$finish;
    
end
endmodule
