`timescale 1ns/1ps

module sipo(clk,rst,sin,q);
  input clk,rst,sin;
  output reg [3:0] q;
  always @(posedge clk)
    begin
    if(rst)
      q <= 4'b0000;
  else
    q <= {q[2:0], sin};
  end
endmodule
