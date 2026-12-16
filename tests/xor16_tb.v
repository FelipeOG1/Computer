module Xor16_tb;

  reg [15:0] a;
  reg [15:0] b;
  wire [15:0] out;

  Xor16 uut(
    .a(a),
    .b(b),
    .out(out)
  );

  initial begin

    // Both zero
    a = 16'h0000;
    b = 16'h0000;
    #10;
    if (out !== 16'h0000)
      $display("FAIL: 0000 ^ 0000 = %h", out);
    else
      $display("PASS: Both zero");

    // Both one
    a = 16'hFFFF;
    b = 16'hFFFF;
    #10;
    if (out !== 16'h0000)
      $display("FAIL: FFFF ^ FFFF = %h", out);
    else
      $display("PASS: Both one");

    // Alternating bits
    a = 16'hAAAA;
    b = 16'h5555;
    #10;
    if (out !== 16'hFFFF)
      $display("FAIL: AAAA ^ 5555 = %h", out);
    else
      $display("PASS: Alternating bits");

    // Same alternating pattern
    a = 16'hAAAA;
    b = 16'hAAAA;
    #10;
    if (out !== 16'h0000)
      $display("FAIL: AAAA ^ AAAA = %h", out);
    else
      $display("PASS: Identical patterns");

    // Different patterns
    a = 16'h1234;
    b = 16'h5678;
    #10;
    if (out !== 16'h444C)
      $display("FAIL: 1234 ^ 5678 = %h", out);
    else
      $display("PASS: Different patterns");

    // One bit at a time
    a = 16'h0001;
    b = 16'h0000;
    #10;
    if (out !== 16'h0001)
      $display("FAIL: Single bit test = %h", out);
    else
      $display("PASS: Single bit test");

    $display("Tests completed.");
    $finish;

  end

endmodule

