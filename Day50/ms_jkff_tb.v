`timescale 1ns/1ps

module tb;
  reg clk, rst, j, k;
  wire q, qbar;

  ms_jkff DUT(clk, rst, j, k, q, qbar);

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
    begin
    rst = 1; j = 0; k = 0;
    @(negedge clk); rst = 0; j = 0; k = 0;
    @(negedge clk); j = 0; k = 1;
    @(negedge clk); j = 1; k = 0;
    @(negedge clk); j = 0; k = 0;
    @(negedge clk); j = 1; k = 1;
    @(negedge clk);
    @(negedge clk); // extra cycle to observe a second toggle
    $finish;
  end
endmodule
