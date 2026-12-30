`timescale 1ns/1ps

module tb_moore;

  reg  clk;
  reg  rst;
  reg  in;
  wire out;

  moore uut (
    .clk(clk),
    .rst(rst),
    .in(in),
    .out(out)
  );

  initial 
  begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial 
  begin
    rst = 0;
    in  = 0;
    #12;
    rst = 1;

    @(negedge clk) in = 1; 
    @(negedge clk) in = 0;
    @(negedge clk) in = 1; 
    @(negedge clk) in = 1; 

    @(negedge clk) in = 0; 
    @(negedge clk) in = 1; 
    @(negedge clk) in = 1;

    @(negedge clk) in = 1; 
    @(negedge clk) in = 0; 
    @(negedge clk) in = 0; 

    #20;
    $finish;
  end

endmodule
