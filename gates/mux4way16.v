module Mux4Way16(
  input wire [15:0] a,
  input wire [15:0] b,
  input wire [15:0] c,
  input wire [15:0] d,
  input wire [1:0] sel,
  output wire [15:0] out
);
  wire [15:0] mux1;
  wire [15:0] mux2;

  Mux16 m1 (
    .a(a),
    .b(b),
    .sel(sel[0]),
    .out(mux1)
  );
  
  Mux16 m2(
    .a(c),
    .b(d),
    .sel(sel[0]),
    .out(mux2)

  );
  
  Mux16 m3(
    .a(mux1),
    .b(mux2),
    .sel(sel[1]),
    .out(out)
  );
  
  
endmodule
