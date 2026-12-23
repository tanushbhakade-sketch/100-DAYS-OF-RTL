'timescale 100ns/1ps
module tb();
  reg clk,rst,ld;
  reg [3:0] pin;
  wire [3:0] pout;

  pipo DUT( .clk(clk) , .rst(rst) , .ld(ld) , .pin(pin) , .pout(pout));

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
  begin
rst=0;ld=0; pin=4'b1101; #5;
rst=1;ld=1; pin=4'b1010; #10;
rst=0; pin=4'b0101; #10;
pin=4'b1011; #10;
pin=4'b1101;ld=0; #10;
pin=4'b0000; #10;
pin=4'b1101;ld=1; #5;
    $finish;
  end
endmodule

  
