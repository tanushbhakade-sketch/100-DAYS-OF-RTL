module moore (
  input  wire clk,
  input  wire rst,   
  input  wire in,
  output reg  out
);

  localparam [2:0] S0 = 3'b000,
                   S1 = 3'b001,
                   S2 = 3'b010,
                   S3 = 3'b011,
                   S4 = 3'b100;

  reg [2:0] prs, nxs;

  always @(posedge clk or negedge rst) begin
    if (!rst)
      prs <= S0;
    else
      prs <= nxs;
  end

  always @(*) begin
    nxs = S0;
    out = 1'b0;

    case (prs)
      S0: begin
        nxs = in ? S1 : S0;
        out = 1'b0;
      end

      S1: begin
        nxs = in ? S1 : S2;
        out = 1'b0;
      end

      S2: begin
        nxs = in ? S3 : S0;
        out = 1'b0;
      end

      S3: begin
        nxs = in ? S4 : S2;
        out = 1'b0;
      end

      S4: begin
        nxs = in ? S1 : S2;
        out = 1'b1; 
      end

      default: 
        begin
        nxs = S0;
        out = 1'b0;
      end
    endcase
  end

endmodule
