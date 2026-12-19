`timescale 100ns/1ps

module tb();
  reg t,clk,rst;
  wire q,qbar;

  t_ff DUT(t,clk,rst,q,qbar);

  initial
    begin
      clk = 1'b0;
      forever #5 clk = ~clk;
    end

  initial
    begin
      rst = 1'b1; t = 1'b0; #10;
      rst = 1'b0;
      t = 1'b0; #10;
      t = 1'b1;#10;
      $finish;
    end
endmodule
