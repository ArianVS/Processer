transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/top_level.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/hexa.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/program_counter.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/adder.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/arithmetic_logic_unit.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc {C:/Users/arian/OneDrive/Documentos/Procesador/riscvpc/register_unit.sv}

