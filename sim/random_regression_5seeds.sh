for s in {1..5}; do
  export SEED=$s
  env LD_LIBRARY_PATH="" vsim -c -l seed_$s.log -do run_random.tcl
done

