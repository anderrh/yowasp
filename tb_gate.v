`timescale 1ns/1ps
// One testbench for every gate. The Makefile fills in:
//   `GATE   which module to test, e.g. or2
//   `TRUTH  the correct y for ab = 00, 01, 10, 11 (read left to right)
//   `VCD    the waveform file to write, e.g. "or2.vcd"
module tb_gate;
    reg  a, b;
    wire y;
    reg  [3:0] truth = `TRUTH;
    integer i, errors = 0;

`ifdef ONE_INPUT
    `GATE uut (.a(a), .y(y));           // NOT has only one input
`else
    `GATE uut (.a(a), .b(b), .y(y));
`endif

    initial begin
        $dumpfile(`VCD);
        $dumpvars(0, tb_gate);

        $display("a b | y");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            #10;
            if (y === truth[3 - i])
                $display("%b %b | %b", a, b, y);
            else begin
                $display("%b %b | %b   <-- WRONG, should be %b", a, b, y, truth[3 - i]);
                errors = errors + 1;
            end
        end

        if (errors == 0) $display("PASS");
        else             $display("FAIL: %0d wrong", errors);
        $finish;
    end
endmodule
