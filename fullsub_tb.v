module testbench;

reg a,b,c; wire d,bt;
integer i;

fsub DUT(.a(a), .b(b), .c(c), .diff(d), .bout(bt));

initial 
begin
    $dumpfile("fsub.vcd");
    $dumpvars(0, testbench);
    for(i = 0; i<8; i +=1)
    begin
        {a,b,c} = i;
        #5;
    end
    $finish;
end
endmodule