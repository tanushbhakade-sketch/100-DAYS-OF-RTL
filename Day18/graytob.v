`timescale 1ns / 100ps

module graytob(
    input [3:0] gray,
    output [3:0] bout
    );
    assign bout[3] = gray[3] ;
    assign bout[2] = bout[3]^gray[2] ;
    assign bout[1] = bout[2]^gray[1] ;
    assign bout[0] = bout[1]^gray[0] ;
   
endmodule
