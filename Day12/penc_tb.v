module testbench;

reg [3:0] i;
wire [1:0] f;

penc DUT (.i(i) , .f(f));

initial 
begin
   /* $dumpfile("penc.vcd");
    $dumpvars(0, testbench); for ICARUS users */
i=4'b0000; #5
i=4'b1001; #10
i=4'b0011; #10
i=4'b1101; #10
i=4'b0101; #10
i=4'b0001; #10
   $finish; 
end
endmodule