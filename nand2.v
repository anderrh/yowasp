// NAND: the only gate written with an operator.
// Every other gate is built by wiring nand2 gates together.
module nand2 (input wire a, input wire b, output wire y);
    assign y = ~(a & b);
endmodule
