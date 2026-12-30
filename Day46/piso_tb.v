`timescale 1ns/1ps

module tb;
  reg clk, rst, ld;
  reg [3:0] pin;
  wire sout;

  piso DUT(clk, rst, ld, pin, sout);

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
    begin
    rst = 0; ld = 0; pin = 4'b1011;
    @(negedge clk); rst = 1; ld = 1; pin = 4'b1011;
    @(negedge clk); ld = 0;
    @(negedge clk);
    @(negedge clk);
    @(negedge clk);
    @(negedge clk); ld = 1; pin = 4'b1101;
    @(negedge clk); ld = 0;
    @(negedge clk);
    $finish;
  end
endmodule
