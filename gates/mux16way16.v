
module Mux16Way16(
  input wire [15:0] a,
  input wire [15:0] b,
  input wire [15:0] c,
  input wire [15:0] d,
  input wire [15:0] e,
  input wire [15:0] f,
  input wire [15:0] g,
  input wire [15:0] h,
  input wire [15:0] i,
  input wire [15:0] j,
  input wire [15:0] k,
  input wire [15:0] l,
  input wire [15:0] m,
  input wire [15:0] n,
  input wire [15:0] o,
  input wire [15:0] p,
  input wire [3:0] sel,
  output wire [15:0] out
);

  wire [15:0] mux1;
  wire [15:0] mux2;

  Mux8Way16 m1(
    .a(a), .b(b), .c(c), .d(d),
    .e(e), .f(f), .g(g), .h(h),
    .sel(sel[2:0]),
    .out(mux1)
  );

  Mux8Way16 m2(
    .a(i), .b(j), .c(k), .d(l),
    .e(m), .f(n), .g(o), .h(p),
    .sel(sel[2:0]),
    .out(mux2)
  );

  Mux16 m3(
    .a(mux1),
    .b(mux2),
    .sel(sel[3]),
    .out(out)
  );

endmodule



