module mux_tb;

  reg a;
  reg b;
  reg sel;
  wire out;

  Mux mux1(
    .a(a),
    .b(b),
    .sel(sel),
    .out(out)
  );

  initial begin

    a = 0; b = 0; sel = 0;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 0; b = 0; sel = 1;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 0; b = 1; sel = 0;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 0; b = 1; sel = 1;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 1; b = 0; sel = 0;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 1; b = 0; sel = 1;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 1; b = 1; sel = 0;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    a = 1; b = 1; sel = 1;
    #10;
    $display("a=%b b=%b sel=%b out=%b", a, b, sel, out);

    $finish;
  end
endmodule
