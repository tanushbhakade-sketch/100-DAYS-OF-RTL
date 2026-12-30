`timescale 1ns/1ps

module t_ff(input t,clk,rst, output reg q, output qbar);

  always@(posedge clk)
    begin
    if(rst)
      q <= 1'b0;
  else
    begin
    case(t)
      1'b0: q <= q;
      1'b1: q <= ~q;
      default: q <= q;
    endcase
  end
    end
  assign qbar = ~q;
endmodule
  
