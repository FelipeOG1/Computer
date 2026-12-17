module Ram(
  input wire [15:0] a,
  input wire [15:0] address,
  
  input wire clk,
  input wire load,
  output wire [15:0] out
);

generate
  for (genvar i=0; i < 16; i = i + 1) begin : REGISTERS
      Register r1(
        .a(a),
        .clk(clk),
        .load(load),
        .out(out)
      )
endgenerate
