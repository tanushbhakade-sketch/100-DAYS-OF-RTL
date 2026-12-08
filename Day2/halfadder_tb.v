`timescale 1ns/100ps
module tb_half_adder;

    reg A,B;
    wire S,C;

    // Instantiate the Unit Under Test (UUT)
    // 'HA' must match the module name inside halfadder.v
    HA uut (S,C,A,B);  //.A(A), .S(S), .B(B), .C(C) order of input doesn't matter in this kind of variables 
    integer i;
    initial begin
        // Generate the VCD file for GTKWave
        //$dumpfile("half_adder.vcd"); 
        //$dumpvars(0, tb_half_adder); Uncomment if using Icarus verilog

        $display("Time | A B | S C");
        $display("----------------------");
       
       $monitor("%4t | %b %b |  %b %b", $time, A, B, S, C);
       for(i = 0; i<4; i = i + 1)
       begin
        {A,B} = i; #10;
       //  $display("%4t | %b %b |  %b %b", $time, A, B, S, C); // for continuos printing, we can use monitor outside as it checks continously outside the loop
       end
        $finish;
    end

endmodule