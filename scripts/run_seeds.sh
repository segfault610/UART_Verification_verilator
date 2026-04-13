#!/bin/bash

# Remove preload issue
unset LD_PRELOAD

rm -f sim/seed_*.log

cd sim || exit

echo "Compiling..."
vsim -c -do compile.tcl

if [ $? -ne 0 ]; then
  echo "Compilation failed. Exiting."
  exit 1
fi

for s in {1..5}
do
  echo "Running seed $s"
  vsim -c \
       -sv_seed $s \
       -gSIM_SPEED=1 \
       -l seed_$s.log \
       work.tb_uart_random \
       -do "run -all; quit -f"
done

echo "---- SUMMARY ----"
grep "SEED SUMMARY" seed_*.log

