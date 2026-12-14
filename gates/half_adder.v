module half_adder(
  input wire a,
  input wire b,
  output wire carry,
  output wire sum
);

  Xor x1 (.a(a), .b(b), .out(sum)); 
  And a1 (.a(a), .b(b), .out(carry));

endmodule

