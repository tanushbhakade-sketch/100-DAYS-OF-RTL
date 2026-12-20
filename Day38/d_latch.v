module dlatch(input d,en, output reg q);

  always@(d,en)
    begin
    if(en)
      q = d;
  end
endmodule
