#start of run seeds
#!/bin/bash
# Clear old logs
rm -f seed_*.log

for s in {1..5}
do
  echo "--- RUNNING SEED: $s ---"
  # -sv_seed sets the randomization seed
  # -gSIM_SPEED=1 makes the UART bits 10 cycles long instead of 234
  env LD_LIBRARY_PATH="" vsim -c -sv_seed $s -gSIM_SPEED=1 -l seed_$s.log -do run_random_base.tcl work.tb_uart_random
done

echo "Regression Complete. Summarizing..."
grep "SEED SUMMARY" seed_*.log

