`timescale 1ns/1ps

module updown_cnt(input clk,rst,en, output reg [3:0] q);

  always @(posedge clk or negedge rst)
    begin
    if(rst)
      q <= 4'b0000;
  else if(en)
    q <= q + 1;
  else
    q <= q - 1;
  end
endmodule
