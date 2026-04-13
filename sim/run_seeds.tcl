# VIT Project - Group 12: Automation Script
# Force a clean work library
if {[file exists work]} {
    file delete -force work
}
vlib work
vmap work work

# Compile Design and Testbench
vlog -sv ../rtl/uart_tx.sv
vlog -sv ../rtl/uart_rx.sv
vlog -sv ../rtl/uart_top.sv
vlog -sv ../tb/tb_uart_random.sv

# Log all output to transcript
transcript file "transcript"

for {set s 1} {$s <= 5} {incr s} {
    puts "--- RUNNING SIMULATION WITH SEED: $s ---"
    # Execute simulation in CLI mode with seed override
    vsim -c -sv_seed $s work.tb_uart_random -gSIM_SPEED=1 -do "run -all; quit -f"
}

transcript file ""
puts "Automation complete. Check 'transcript' for results."
quit -f

