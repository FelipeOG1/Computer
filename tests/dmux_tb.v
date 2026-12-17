module Dmux_tb;

  reg in;
  reg sel;
  wire a;
  wire b;

  Dmux dmux1(
    .in(in),
    .sel(sel),
    .a(a),
    .b(b)
  );

  initial begin
    in = 0; sel = 0;
    #10;
    $display("in=%b sel=%b a=%b b=%b expected=0 0", in, sel, a, b);

    in = 0; sel = 1;
    #10;
    $display("in=%b sel=%b a=%b b=%b expected=0 0", in, sel, a, b);

    in = 1; sel = 0;
    #10;
    $display("in=%b sel=%b a=%b b=%b expected=1 0", in, sel, a, b);

    in = 1; sel = 1;
    #10;
    $display("in=%b sel=%b a=%b b=%b expected=0 1", in, sel, a, b);

    $finish;
  end

endmodule

