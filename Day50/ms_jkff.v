module ms_jkff(clk,rst,j,k,q,qbar);
  input clk,rst,j,k;
  output reg q;
  output qbar;

  reg master;

  always @(posedge clk or posedge rst)
    begin
      if(rst)
        master <= 1'b0;
      else 
        case({j,k})
          2'b00: master <= master;
          2'b01: master <= 1'b0;
          2'b10: master <= 1'b1;
          2'b11: master <= ~master;
        endcase
    end

  always @(negedge clk or posedge rst) 
  begin
    if (rst)
      q <= 1'b0;
    else
      q <= master;
  end

  assign qbar = ~q;

endmodule
