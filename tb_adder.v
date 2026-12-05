`timescale 1ns/1ps

module tb_adder;
    reg a, b, cin;
    wire sum, cout;

    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("adder.vcd");
        $dumpvars(0, tb_adder);

        $display("A B Cin | Cout Sum");
        $display("--------+---------");
        for (integer i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            #10;
            $display("%b %b  %b  |  %b    %b", a, b, cin, cout, sum);
        end
        $finish;
    end
endmodule
