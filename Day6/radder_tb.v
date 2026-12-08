`timescale 1ns/100ps
module testbench;

reg [3:0] a,b;
reg cin; 
wire [3:0] sum;
wire cout;

adder_4_bit DUT(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

initial 
begin
   /* $dumpfile("ripple.vcd");
    $dumpvars(0, testbench); for icarus verilog users */
    a = 4'b0010; b = 4'b1000; cin = 0;
    #10 a = 4'b1100; b = 4'b1010; cin = 0;
    #10 a = 4'b1111; b = 4'b1101; cin = 1;
    #10 a = 4'b1101 ; b = 4'b1110; cin = 1;
    #10 $finish;
end
endmodule