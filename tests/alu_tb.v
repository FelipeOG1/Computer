
module ALU_tb;

  reg [15:0] x, y;
  reg zx, nx, zy, ny, f, no;

  wire [15:0] out;
  wire zr, ng;

  ALU uut(
    .x(x), .y(y),
    .zx(zx), .nx(nx),
    .zy(zy), .ny(ny),
    .f(f), .no(no),
    .out(out), .zr(zr), .ng(ng)
  );

  task test;
    input [15:0] tx, ty;
    input tzx, tnx, tzy, tny, tf, tno;
    input [15:0] expected;

    begin
      x = tx; y = ty;
      zx = tzx; nx = tnx;
      zy = tzy; ny = tny;
      f = tf; no = tno;

      #10;

      $display(
        "x=%h y=%h controls=%b%b%b%b%b%b out=%h expected=%h zr=%b ng=%b",
        x, y, zx, nx, zy, ny, f, no, out, expected, zr, ng
      );

      if (out !== expected)
        $display("FAIL");
      else
        $display("PASS");
    end
  endtask

  initial begin

    // x = 1234, y = 00FF

    // Constant operations
    test(16'h1234, 16'h00FF, 1,0,1,0,1,0, 16'h0000); // 0
    test(16'h1234, 16'h00FF, 1,1,1,1,1,1, 16'h0001); // 1
    test(16'h1234, 16'h00FF, 1,1,1,0,1,0, 16'hFFFF); // -1

    // Direct and negated inputs
    test(16'h1234, 16'h00FF, 0,0,1,1,0,0, 16'h1234); // x
    test(16'h1234, 16'h00FF, 1,1,0,0,0,0, 16'h00FF); // y
    test(16'h1234, 16'h00FF, 0,0,1,1,0,1, 16'hEDCB); // !x
    test(16'h1234, 16'h00FF, 1,1,0,0,0,1, 16'hFF00); // !y
    test(16'h1234, 16'h00FF, 0,0,1,1,1,1, 16'hEDCC); // -x
    test(16'h1234, 16'h00FF, 1,1,0,0,1,1, 16'hFF01); // -y

    // Arithmetic
    test(16'h1234, 16'h00FF, 0,1,1,1,1,1, 16'h1235); // x+1
    test(16'h1234, 16'h00FF, 1,1,0,1,1,1, 16'h0100); // y+1
    test(16'h1234, 16'h00FF, 0,0,1,1,1,0, 16'h1233); // x-1
    test(16'h1234, 16'h00FF, 1,1,0,0,1,0, 16'h00FE); // y-1
    test(16'h1234, 16'h00FF, 0,0,0,0,1,0, 16'h1333); // x+y
    test(16'h1234, 16'h00FF, 0,1,0,0,1,1, 16'h1135); // x-y
    test(16'h1234, 16'h00FF, 0,0,0,1,1,1, 16'hEECB); // y-x

    // Logic
    test(16'h1234, 16'h00FF, 0,0,0,0,0,0, 16'h0034); // x&y
    test(16'h1234, 16'h00FF, 0,1,0,1,0,1, 16'h12FF); // x|y

    $finish;
  end

endmodule

