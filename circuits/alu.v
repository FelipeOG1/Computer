
module ALU(
  input wire [15:0] x,
  input wire [15:0] y,
  input wire zx,
  input wire nx,
  input wire zy,
  input wire ny,
  input wire f,
  input wire no,

  output wire [15:0] out,
  output wire zr,
  output wire ng
);

  wire [15:0] x_zero;
  wire [15:0] x_neg;

  wire [15:0] y_zero;
  wire [15:0] y_neg;

  wire [15:0] x_final;
  wire [15:0] y_final;

  wire [15:0] and_result;
  wire [15:0] add_result;

  wire [15:0] selected_result;
  wire [15:0] not_result;

  And16 x1(
    .a(x),
    .b({16{~zx}}),
    .out(x_zero)
  );

  Not16 x2(
    .a(x_zero),
    .out(x_neg)
  );

  Mux16 x3(
    .a(x_zero),
    .b(x_neg),
    .sel(nx),
    .out(x_final)
  );

  And16 y1(
    .a(y),
    .b({16{~zy}}),
    .out(y_zero)
  );

  Not16 y2(
    .a(y_zero),
    .out(y_neg)
  );

  Mux16 y3(
    .a(y_zero),
    .b(y_neg),
    .sel(ny),
    .out(y_final)
  );

  And16 a1(
    .a(x_final),
    .b(y_final),
    .out(and_result)
  );

  Add16 a2(
    .a(x_final),
    .b(y_final),
    .out(add_result)
  );

  Mux16 m1(
    .a(and_result),
    .b(add_result),
    .sel(f),
    .out(selected_result)
  );

  Not16 n1(
    .a(selected_result),
    .out(not_result)
  );

  Mux16 m2(
    .a(selected_result),
    .b(not_result),
    .sel(no),
    .out(out)
  );

  assign zr = (out == 16'h0000);

  assign ng = out[15];

endmodule

