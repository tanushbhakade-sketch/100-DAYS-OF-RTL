module testbench;

reg i,en;
reg [2:0] s;
wire [7:0] out;

demux DUT (.i(i), .en(en), .sel(s), .out(out));

initial 
begin
    /*$dumpfile("demux1to8.vcd");
    $dumpvars(0, testbench); For ICARUS VERILOG USERS */
    i=1;en=1;
s=3'b000; #10
s=3'b001; #10
s=3'b010; #10
s=3'b011; #10
s=3'b100; #10
s=3'b101; #10
s=3'b110; #10
s=3'b111; #10
en=0; #10
en=1; #10
i=0; #10
i=1; #10
$finish;
end
endmodule