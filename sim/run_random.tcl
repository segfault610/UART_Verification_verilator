# sim/run_random.tcl
if {[file exists work]} { file delete -force work }
vlib work
vmap work work

# Compile
vlog -sv ../rtl/uart_tx.sv ../rtl/uart_rx.sv ../rtl/uart_top.sv ../tb/tb_uart_random.sv

# Load the simulation with the SEED from the environment
# We use vsim here so the bash command stays simple
vsim -c -sv_seed $env(SEED) -gSIM_SPEED=1 work.tb_uart_random

# Execute and exit
run -all
quit -f

