# Build every logic gate out of NAND, one at a time.
#
#   make or2         test a gate (prints its truth table and PASS/FAIL)
#   make or2-wave    open its waveform in GTKWave
#   make or2-pic     draw its circuit as or2.png (needs Graphviz)
#   make             test every gate listed in DONE
#   make waves       open GTKWave for every gate in DONE (one window each)
#   make pics        draw every gate in DONE as <gate>.png
#   make clean       delete generated files
#
# To add a gate: write its .v file, then fill in its USES line below,
# and once it passes add it to DONE.

GATES = nand2 not1 and2 or2 nor2 xor2 xnor2

# Gates that are finished. make with no target tests these.
DONE = nand2 or2

# Correct output y for inputs ab = 00 01 10 11
TRUTH_nand2 = 1110
TRUTH_not1  = 1100
TRUTH_and2  = 0001
TRUTH_or2   = 0111
TRUTH_nor2  = 1000
TRUTH_xor2  = 0110
TRUTH_xnor2 = 1001

# Which other gates each one is built from (their .v files get compiled too)
USES_nand2 =
USES_or2   = nand2
USES_not1  =
USES_and2  =
USES_nor2  =
USES_xor2  =
USES_xnor2 =

# not1 has one input (a), so the testbench ignores b for it
FLAGS_not1 = -DONE_INPUT

# --------------------------------------------------------------------

files = $(1).v $(addsuffix .v,$(USES_$(1)))

all: $(DONE)

$(GATES): %:
	iverilog -s tb_gate -o $@.vvp -DGATE=$@ -DTRUTH=$(TRUTH_$@) $(FLAGS_$@) \
	    tb_gate.v $(call files,$@)
	vvp -n $@.vvp +vcd=$@.vcd

$(addsuffix -wave,$(GATES)): %-wave: %
	gtkwave $*.vcd gate.gtkw &

$(addsuffix -pic,$(GATES)): %-pic:
	yowasp-yosys -q -p "read_verilog $(call files,$*); hierarchy -top $*; proc; show -format dot -prefix $* $*"
	dot -Tpng $*.dot -o $*.png

waves: $(addsuffix -wave,$(DONE))

pics: $(addsuffix -pic,$(DONE))

clean:
	rm -f *.vvp *.vcd *.dot *.png

.PHONY: all waves pics clean $(GATES) $(addsuffix -wave,$(GATES)) $(addsuffix -pic,$(GATES))
