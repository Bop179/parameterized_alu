SRC  = full_adder.sv ripple_adder.sv alu.sv
TB   = alu_tb.sv
DEFS = $(if $(N),-DN=$(N))
OBJ  = obj/n$(or $(N),8)

test: $(OBJ)/Valu_tb
	./$(OBJ)/Valu_tb

$(OBJ)/Valu_tb: $(SRC) $(TB)
	@mkdir -p $(OBJ)
	verilator --binary --timing --trace -Wno-fatal $(DEFS) -Mdir $(OBJ) --top-module alu_tb $(SRC) $(TB)

wave: test
	surfer wave.vcd

clean:
	rm -rf obj wave.vcd

.PHONY: test wave clean
