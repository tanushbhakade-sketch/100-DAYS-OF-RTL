`timescale 1ns/1ps

module d_ff(input d,clk,rst, output reg q, output  qbar);

  always@(posedge clk)
    begin
    if(rst)
      q <= 1'b0;
  else
      q <= d;
  end
  assign qbar = ~q;
endmodule

    
