`timescale 1ns/1ps

module t_ff(input clk, rst, t, output reg q);
  always @(posedge clk or negedge rst) begin
    if (!rst)
      q <= 1'b0;
    else if (t)
      q <= ~q;
    else
      q <= q;
  end
endmodule

module t_cnt(clk, rst, q, qbar);
  input clk, rst;
  output [3:0] q;
  output [3:0] qbar;

  wire t = 1'b1;

  t_ff t1(clk,  rst, t, q[0]);
  t_ff t2(q[0], rst, t, q[1]);
  t_ff t3(q[1], rst, t, q[2]);
  t_ff t4(q[2], rst, t, q[3]);

  assign qbar = ~q;
endmodule
