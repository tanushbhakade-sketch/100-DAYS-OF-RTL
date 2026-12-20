`timescale 100ns/1ps

module tb();
reg d,en; 
wire q;

  dlatch DUT(d,en,q);

  initial
    begin
      en = 1'b0; d = 1'b0; #10;
      en = 1'b1;
      d = 1'b0; #10;
      d = 1'b1; #10;
      $finish;
    end
endmodule
