remove_design -all
set search_path {../lib}
set target_library {lsi_10k.db}
set link_library "* lsi_10k.db"

analyze -format verilog {../rtl/aux_interface.v} 

elaborate aux_interface

link 

check_design

current_design  aux_interface

compile_ultra

write_file -f verilog -hier -output aux_synth.v
