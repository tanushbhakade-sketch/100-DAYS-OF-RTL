`timescale 1ns/1ps

module tb();
  reg clk, rst, in;
  wire out;

  seq_det_mealy DUT(clk, rst, in, out);

  initial
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
    begin
    rst = 0; in = 0;
    @(negedge clk); rst = 1; in = 1;
    @(negedge clk); in = 0;
    @(negedge clk); in = 1;
    @(negedge clk); in = 0;
    @(negedge clk); in = 1;
    @(negedge clk); in = 1; // detects 1st "1011" -> out = 1
    @(negedge clk); in = 0;
    @(negedge clk); in = 1;
    @(negedge clk); in = 1; // detects overlapping 2nd "1011" -> out = 1
    @(negedge clk); in = 0;
    @(negedge clk);
    $finish;
  end
endmodule
