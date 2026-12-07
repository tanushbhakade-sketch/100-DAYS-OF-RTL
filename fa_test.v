module testbench;
reg a,b,c; wire sum,cout;
FA DUT(.A(a),.B(b), .D(c) , .S(sum), .C(cout) );
integer i;

initial 
begin
    $dumpfile("fulladder.vcd");
    $dumpvars(0, testbench);
    for(i = 0; i<8; i = i + 1)
    begin
        {a,b,c} = i;
        #5;
        $display("T = %0t, a = %b, b = %b, c = %b, sum = %b, cout = %b ", $time, a, b, c, sum,cout);
    end
    #5 $finish;
end
endmodule