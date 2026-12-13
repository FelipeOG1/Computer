module Not16_tb;

    reg [15:0] a;
    wire [15:0] out;

    Not16 not1(
        .a(a),
        .out(out)
    );

    initial begin
        a = 16'b0000000000000000;
        #10;
        $display("a=%b out=%b", a, out);

        a = 16'b1111111111111111;
        #10;
        $display("a=%b out=%b", a, out);

        a = 16'b1010101010101010;
        #10;
        $display("a=%b out=%b", a, out);

        a = 16'b1100110011001100;
        #10;
        $display("a=%b out=%b", a, out);

        $finish;
    end
endmodule
