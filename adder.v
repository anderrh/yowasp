module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    // Adds a, b, and carry-in; concatenates carry-out and sum
    assign {cout, sum} = a + b + cin;
endmodule
module neg (
    input  wire[7:0] a,
    output wire out,
);
    // Adds a, b, and carry-in; concatenates carry-out and sum
    assign {cout, sum} = ~(a) + 1;
endmodule
