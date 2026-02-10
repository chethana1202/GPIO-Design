remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog {../rtl/register.v}

elaborate register

link 

check_design

current_design  register

compile_ultra

write_file -f verilog -hier -output register_synth.v
