`timescale 1ns/1ps

module tb();
  reg clk, rst, ld;
  reg [3:0] pin;
  wire [3:0] pout;

  pipo DUT(.clk(clk), .rst(rst), .ld(ld), .pin(pin), .pout(pout));

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial
    begin
    rst = 1; ld = 1; pin = 4'b1010;
    @(negedge clk); rst = 0; pin = 4'b0101;
    @(negedge clk); pin = 4'b1011;
    @(negedge clk); ld = 0;  pin = 4'b1101;
    @(negedge clk); pin = 4'b0000;
    @(negedge clk); ld = 1;  pin = 4'b1101;
    @(negedge clk);
    $finish;
  end
endmodule
