`timescale 1ns/1ps

module tb();
  reg j,k,rst,clk;
  wire q,qbar;
  jk_ff DUT(j,k,clk,rst,q,qbar);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end
  
  initial
    begin
    rst = 1'b1; j = 1'b0; k = 1'b0; #10;
    rst = 1'b0;
      j = 1'b0; k = 1'b0; #10;
      j = 1'b1; k = 1'b0; #10;
      j = 1'b0; k = 1'b1; #10;
      j = 1'b1; k = 1'b1; #10;
      $finish;  
    end
endmodule
