`timescale 1ns/1ps

module tb();
  reg clk, rst, d;
  wire q, master;

  master_slave_dff DUT(clk, rst, d, master, q);

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial
    begin
    rst = 0; d = 1;
    @(negedge clk); rst = 1; d = 1;
    @(negedge clk); d = 0;
    @(negedge clk); d = 1;
    @(negedge clk); d = 0;
    @(negedge clk); d = 1;
    @(negedge clk);
    $finish;
  end
endmodule
