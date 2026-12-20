`timescale 100ns/1ps

module tb();
  reg clk,rst,sin;
  wire [3:0] q;

  sipo DUT(clk,rst,sin,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  initial
    begin
rst=0; sin=1; #5
rst=1; sin=0; #10
rst=0; sin=1; #10
sin=1; #10
sin=1; #10
sin=0; #10
sin=1; #5
      $finish;
    end
endmodule
      
