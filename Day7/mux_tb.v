module testbench;

reg i0,i1,s; wire f;
mux2to1 DUT(.i0(i0), .i1(i1), .s(s), .f(f));

initial 
begin
    /*$dumpfile("mux.vcd");
    $dumpvars(0,testbench); for icarus verilog */
     s = 0; i0 = 0; i1 = 0 ; #10;
     s = 0; i0 = 1; i1 = 0 ; #10;
     s = 1; i0 = 1; i1 = 0 ; #10;
     s = 1; i0 = 0; i1 = 1 ; #10;
     $finish;
end
endmodule
