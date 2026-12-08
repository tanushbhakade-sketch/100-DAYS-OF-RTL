module testbench;

reg a,b; wire and_o, or_o, not_o, xor_o, xnor_o, nand_o, nor_o;

gates DUT(
    .a(a),
    .b(b),
    .and_out(and_o),
    .or_out(or_o),
    .not_out(not_o),
    .xor_out(xor_o),
    .xnor_out(xnor_o),
    .nand_out(nand_o),
    .nor_out(nor_o)
);

initial 
begin
   // $dumpfile("gates.vcd"); Uncomment if you are using Icarus Verilog
   // $dumpvars(0, testbench);
    a = 0 ; b = 0;
    #10 a = 0 ; b = 1;
    #10 a = 1 ; b = 0;
    #10 a = 1 ; b = 1;
    #10 $finish;
end
endmodule