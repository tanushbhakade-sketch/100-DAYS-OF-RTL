`timescale 100ns/1ps

module tb();
  reg t,clk,rst;
  wire q;
  t_cnt DUT (t,clk,rst,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
    begin
      rst=0; #5;
      rst=1;#10;
      rst=0;#120;
      $finish;
    end
endmodule
