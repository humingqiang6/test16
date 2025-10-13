# Простой Makefile для симуляции Verilog
# Предполагает, что установлены iverilog и vvp

SIMULATOR = iverilog
FLAGS = -Wall
TOP_MODULE = tb_d_flip_flop
VVP = vvp

# Имя сгенерированного тестового файла
TB_FILE = $(wildcard tb_d_flip_flop_*.v)

all: sim

sim: $(TB_FILE) d_flip_flop.v
	$(SIMULATOR) $(FLAGS) -o $(TOP_MODULE) $^
	$(VVP) $(TOP_MODULE)

clean:
	rm -f $(TOP_MODULE) *.vcd

.PHONY: all sim clean