module And16_tb;

    reg [15:0] a;
    reg [15:0] b;
    wire [15:0] out;

    And16 and1(
        .a(a),
        .b(b),
        .out(out)
    );

    initial begin
        a = 16'b0000000000000000;
        b = 16'b1111111111111111;
        #10;
        $display("a=%b b=%b out=%b", a, b, out);

        a = 16'b1111111111111111;
        b = 16'b1111111111111111;
        #10;
        $display("a=%b b=%b out=%b", a, b, out);

        a = 16'b1010101010101010;
        b = 16'b0101010101010101;
        #10;
        $display("a=%b b=%b out=%b", a, b, out);

        a = 16'b1100110011001100;
        b = 16'b1111000011110000;
        #10;
        $display("a=%b b=%b out=%b", a, b, out);

        $finish;
    end
endmodule
