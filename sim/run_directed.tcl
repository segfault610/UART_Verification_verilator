do compile.tcl

vsim -c -gSIM_SPEED=1 work.tb_uart_directed

run -all
quit -f

