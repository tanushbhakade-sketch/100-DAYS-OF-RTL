`timescale 1ns/1ps

module tb();
  reg s,r,clk, rst;
  wire q,qbar;
  sr_ff DUT (s,r,clk,rst,q,qbar);
  
initial
  begin
    clk = 0;
    forever  #5 clk = ~clk;
  end
  
  initial 
    begin
    rst = 1'b1; s = 1'b0; r = 1'b0; #10;
    rst = 1'b0;
    s = 1'b0; r = 1'b1; #10;
    s = 1'b1; r = 1'b0; #10;
    s = 1'b0; r = 1'b0; #10;
    s = 1'b1; r = 1'b1; #10;
      $finish; 
    end
    endmodule
