module testbench;

reg [3:0] a,b;
wire gt,lt,eq;

comp_4bit DUT(.a(a), .b(b), .gt(gt), .lt(lt), .eq(eq));

initial 
begin
    $dumpfile("comp4.vcd");
    $dumpvars(0, testbench);
    a = 4'b000; b = 4'b1111; #10
    a = 4'b0011; b = 4'b1100; #10
    a = 4'b1010; b = 4'b1110; #10
    a = 4'b0001; b = 4'b0111; #10
    $finish;
end
endmodule