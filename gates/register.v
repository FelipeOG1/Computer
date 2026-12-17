module Register(
  
  input wire [15:0] a,
  input wire clk,
  input wire load,
  output wire [15:0] out
);
  
  generate
    for (genvar i = 0; i < 16; i = i + 1) begin : BITS
      Bit b1(
        .a(a[i]),
        .load(load),
        .clk(clk),
        .out(out[i])
      );
    end
  endgenerate

endmodule



