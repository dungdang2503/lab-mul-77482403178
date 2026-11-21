
# Lab 2 - Makefile bo nhan mul16

TOP = mul16
TB_TOP = tb_mul16_smoke

# TODO 1
RTL := $(wildcard rtl/*.sv)
TB := $(wildcard tb/*.sv)

A ?= 13
B ?= 11
W ?= 4

# TODO 2
help:
	@echo "Cac lenh: make lint, sim, sim-icarus, wave, trace, clean, logs"

# TODO 3
lint:
	verilator --lint-only -Wall -Wno-fatal --top-module $(TOP) $(RTL)

# TODO 4
sim:
	mkdir -p sim
	verilator --binary --timing --trace -Wno-fatal -j 0 --top-module $(TB_TOP) --Mdir sim/obj $(RTL) $(TB)
	./sim/obj/V$(TB_TOP)

# TODO 5
sim/$(TB_TOP).vvp: $(RTL) $(TB)
	mkdir -p sim
	iverilog -g2012 -s $(TB_TOP) -o $@ $^

sim-icarus: sim/$(TB_TOP).vvp
	vvp -n $<

# TODO 6
wave:
	gtkwave sim/dump.vcd &

# TODO 7
trace:
	python3 sw/model/mul_model.py $(A) $(B) --w $(W)

# TODO 8
clean:
	rm -rf sim

# TODO 9 - Phan 5 Tcl
logs:
	tclsh sw/scripts/tong_hop_log.tcl

.PHONY: help lint sim sim-icarus wave trace clean logs

