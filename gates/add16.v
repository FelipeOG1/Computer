module Add16(
  input wire[15:0] a,
  input wire[15:0] b,
  output wire[15:0] out
  
);

  wire [16:0] carry;
  assign carry[0] = 1'b0;
  
  generate
    for (genvar i=0; i < 16; i = i + 1) begin : ADDERS
      FullAdder faaa(
        .a(a[i]),
        .b(b[i]),
        .c(carry[i]),
        .sum(out[i]),
        .carry(carry[i + 1])
      );


    end
  endgenerate

endmodule




