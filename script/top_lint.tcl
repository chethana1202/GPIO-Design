#Liberty files are needed for logical and physical netlist designs
set search_path "./"
set link_library " "

set_app_var enable_lint true

configure_lint_setup -goal lint_rtl

analyze -verbose -format verilog "../rtl/apb_slave_interface.v ../rtl/definitions.v ../rtl/io_interface.v ../rtl/aux_interface.v ../rtl/register.v ../rtl/gpio_top.v"

elaborate gpio_top

check_lint

waive_lint -tag "STARC05-2.5.1.2" -add top2

report_lint -verbose -file ../report/report_gpio_top_lint.txt
