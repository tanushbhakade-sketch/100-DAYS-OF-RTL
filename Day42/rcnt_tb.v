`timescale 1ns/1ps

module tb();

  reg clk, rst;
  wire [3:0] q;

  ring_cnt DUT (clk, rst, q);

  initial 
   begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial
   begin
    rst = 0; #5;
    rst = 1; #10;
    rst = 0; #50;
    $finish;
  end

endmodule



