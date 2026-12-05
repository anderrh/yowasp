// OR from 3 NANDs:
//   na = NAND(a, a)   = NOT a
//   nb = NAND(b, b)   = NOT b
//   y  = NAND(na, nb) = NOT(NOT a AND NOT b) = a OR b
module or2 (input wire a, input wire b, output wire y);
    wire na, nb;

    nand2 g1 (.a(a),  .b(a),  .y(na));
    nand2 g2 (.a(b),  .b(b),  .y(nb));
    nand2 g3 (.a(na), .b(nb), .y(y));
endmodule
