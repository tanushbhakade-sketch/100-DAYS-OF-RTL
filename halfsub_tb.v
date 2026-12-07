module testbench;

reg a,b; wire d,borrow;

halfs DUT(.a(a), .b(b), .diff(d), .bout(borrow));

initial 
begin
    $dumpfile("halfsub.vcd");
    $dumpvars(0, testbench);
        a = 0; b =0;
    #10 a = 0; b =1;
    #10 a = 1; b =0;
    #10 a = 1; b =1;
    #10 $finish;
end
endmodule