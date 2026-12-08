module testbench;
reg [7:0]i;
wire [2:0] out;
enc dut (.i(i), .f(out));


initial
begin
   /* $dumpfile("encoder.vcd");
    $dumpvars(0, testbench); for ICARUS users */
i=8'b00000001; #10
i=8'b00000010; #10
i=8'b00000100; #10
i=8'b00001000; #10
i=8'b00010000; #10
i=8'b00100000; #10
i=8'b01000000; #10
i=8'b10000000; #10
$finish;
end
endmodule