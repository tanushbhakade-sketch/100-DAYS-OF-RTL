`timescale 1ns / 100ps

module tb;

reg [3:0] in; wire out;

oddparity_gen DUT(in , out);


initial
begin
 in = 4'b0000; 
#10 in = 4'b0111;
#10 in = 4'b0011;
#10 in = 4'b1000;

#10 $finish;
end
endmodule