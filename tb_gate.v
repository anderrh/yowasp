`timescale 1ns/1ps
// One testbench for every gate. The Makefile (and .vscode/settings.json) set:
//   `GATE   which module to test, e.g. or2
//   `TRUTH  the correct y for ab = 00, 01, 10, 11 (read left to right), e.g. 0111
// and vvp is run with +vcd=or2.vcd to name the waveform file.

module tb_gate;
    reg  a, b;
    wire y;
    reg  [3:0] truth = 4'b`TRUTH;
    integer i, errors = 0;
    reg [8*64:1] vcd_file;

`ifdef ONE_INPUT
    `GATE uut (.a(a), .y(y));           // NOT has only one input
`else
    `GATE uut (.a(a), .b(b), .y(y));
`endif

    initial begin
        if (!$value$plusargs("vcd=%s", vcd_file)) vcd_file = "gate.vcd";
        $dumpfile(vcd_file);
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
