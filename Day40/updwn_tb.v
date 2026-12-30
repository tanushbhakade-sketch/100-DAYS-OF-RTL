`timescale 1ns/1ps

module tb();
reg clk, rst, en;
wire [3:0] q; 
  updown_cnt DUT(clk,rst,en,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
    begin
     en=0;rst=0; #5;
     en=1;rst=1; #5;
     en=1;rst=0;#85;
     en=0;rst=0; #90;
      $finish;
    end
endmodule
