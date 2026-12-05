alu:
	iverilog -o sim.vvp tb_adder.v synth_adder.v
	vvp sim.vvp
	gtkwave adder.vcd
