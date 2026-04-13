#!/bin/bash
# 1. Compile everything
echo "--- COMPILING DESIGN ---"
env LD_LIBRARY_PATH="" vsim -c -do compile.tcl

# 2. Run the seeds
for s in {1..5}
do
  echo "--- RUNNING SEED: $s ---"
  # We run vsim in batch mode (-batch) to ensure it exits properly
  env LD_LIBRARY_PATH="" vsim -batch -sv_seed $s -gSIM_SPEED=1 -l seed_$s.log work.tb_uart_random -do "run -all; quit -f"
done

echo ""
echo "---------------------------------------"
echo "        REGRESSION RESULTS             "
echo "---------------------------------------"
grep "SEED SUMMARY" seed_*.log || echo "No summary found. Check logs for crashes."

