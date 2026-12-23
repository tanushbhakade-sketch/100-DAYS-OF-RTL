`timescale 100ns/1ps

module tb();
reg clk,rst,d;
  wire q,master;

  master_slave_dff DUT(clk,rst,d,master,q);

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
    begin
d=1;rst=0; #10;
d=1;rst=1; #5;
d=1;rst=0; #10;
d=0;rst=0; #10;
d=1;rst=0; #10;
d=0;rst=0; #10;
d=1;rst=0; #10;

      $finish;
    end
endmodule
