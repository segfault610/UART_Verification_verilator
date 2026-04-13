# Clean library
if {[file exists work]} { file delete -force work }
vlib work
vmap work work

# Compile all files
vlog -sv \
    ../rtl/uart_tx.sv \
    ../rtl/uart_rx.sv \
    ../rtl/uart_top.sv \
    ../tb/tb_uart_directed.sv \
    ../tb/tb_uart_random.sv

