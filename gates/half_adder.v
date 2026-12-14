module half_adder(
  input wire a,
  input wire b,
  output wire carry,
  output wire sum
);

  Xor (.a(a), .b(b), .out(sum)); 
  And (.a(a), .b(b), .out(carry));

endmodule

