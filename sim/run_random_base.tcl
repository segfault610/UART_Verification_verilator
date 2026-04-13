# start of run_random_base.tcl

# Only handle compilation and execution
if {[file exists work]} { file delete -force work }
vlib work
vmap work work

vlog -sv ../rtl/uart_tx.sv ../rtl/uart_rx.sv ../rtl/uart_top.sv ../tb/tb_uart_random.sv

# The actual 'vsim' and 'run' commands will be handled by the bash script
run -all
quit -f

