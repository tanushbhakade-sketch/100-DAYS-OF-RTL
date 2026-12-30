`timescale 1ns/1ps

module tb();
  reg clk, rst, sin;
  wire [3:0] q;

  sipo DUT(clk, rst, sin, q);

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
    begin
    rst = 1; sin = 0;
    @(negedge clk); rst = 0; sin = 1;
    @(negedge clk); sin = 1;
    @(negedge clk); sin = 1;
    @(negedge clk); sin = 0;
    @(negedge clk); sin = 1;
    @(negedge clk);
    $finish;
  end
endmodule
