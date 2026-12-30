`timescale 1ns/1ps

module tb();
  reg clk,rst;
  wire [3:0] q;

  johnson_counter DUT(clk,rst,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  
  initial
    begin
      rst=0;#10;
      rst=1; #90;
      $finish;
    end
endmodule

