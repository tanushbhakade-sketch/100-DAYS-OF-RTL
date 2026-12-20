`timescale 100ns/1ps

module tb();
  reg clk,rst;
  wire q;

  johnson_counter DUT(clk,rst,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  
  initial
    begin
      rst=1; #5
      rst=0;#5
      rst=1; #90
      $finish;
    end
endmodule

