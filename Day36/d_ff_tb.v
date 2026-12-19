`timescale 100ns/1ps

module tb();

reg d,clk,rst;
wire q, qbar;

  d_ff DUT(d,clk,rst,q,qbar);
  initial
    begin
    clk = 1'b0;
  forever #5 clk = ~clk;
  end

  initial
    begin
      rst = 1'b1; d = 1'b0; #10;
      rst = 1'b0;
      d = 1'b0; #10;
      d = 1'b1; #10;
      $finish;
    end
endmodule
