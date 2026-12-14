module Mux8Way16(
  input wire [15:0] a,
  input wire [15:0] b,
  input wire [15:0] c,
  input wire [15:0] d,
  input wire [15:0] e,
  input wire [15:0] f,
  input wire [15:0] g,
  input wire [15:0] h,
  input wire [2:0] sel,
  output wire [15:0] out
);

  wire [15:0] mux1;
  wire [15:0] mux2;
  wire [15:0] mux3;
  wire [15:0] mux4;
  wire [15:0] mux5;
  wire [15:0] mux6;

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
    .a(e),
    .b(f),
    .sel(sel[0]),
    .out(mux3)
  );
  
  Mux16 m4(
    .a(g),
    .b(h),
    .sel(sel[0]),
    .out(mux4)
  );

  Mux16 m5(
    .a(mux1),
    .b(mux2),
    .sel(sel[1]),
    .out(mux5)
  );
  
  Mux16 m6(
    .a(mux3),
    .b(mux4),
    .sel(sel[1]),
    .out(mux6)
  );

  Mux16 m7(
    .a(mux5),
    .b(mux6),
    .sel(sel[2]),
    .out(out)
  ); 
endmodule
