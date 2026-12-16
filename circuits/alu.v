module alu(
  input wire[15:0] x,
  input wire[15:0] y,
  input wire zx,
  input wire nx,
  input wire zy,
  input wire ny,
  input wire f,
  input wire no,
  output wire out
);

  wire and1;
  wire and2;

  wire xor1;
  wire xor2;


  wire add1;
  
  
  And16 a1(
    .a(x),
    .b(false),
    .out(and1)
  );

  And16 a2(
    .a(y),
    .b(),
    .out(and2)
  );

  Xor x1(
    .a(x),
    .b(true),
    .out(xor1)
  )
  
  Xor x2(
    .a(y),
    .b(true),
    .out(xor2)
  )

  Add16 (
    .a(x),
    .b(y),
    .out(add1)
  )
  
  And16 (
    .a(x),
    .b(y),
    .out(and16)
      )

