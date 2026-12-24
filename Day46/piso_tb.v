`timescale 100ns/1ps

module tb;
  reg clk,rst,ld;
  reg [3:0] pin;
  wire [3:0] pout;

  pipo DUT (clk,rst,ld,pin,pout);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
    begin
      rst = 0; ld = 1; pin = 4'b1011; #5;
      rst = 1; ld = 0; pin = 4'b1011; #10;
      rst = 0; pin = 4'b1100; #10;
      pin = 4'b1110; #10;
      ld = 1 ; pin = 4'b1101; #10;
      pin = 4'b0111; #10;
      $finish;
    end
endmodule
  
