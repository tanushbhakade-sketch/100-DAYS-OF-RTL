`timescale 1ns/1ps

module tb();
  reg clk, rst;
  wire [3:0] q, qbar;

  t_cnt DUT (
    .clk(clk),
    .rst(rst),
    .q(q),
    .qbar(qbar)
  );

  initial 
    begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
    begin
    rst = 0; #10; 
    rst = 1; #170; // Let it run through a full 4-bit cycle (16 * 10ns = 160ns)
    $finish;
  end
endmodule
