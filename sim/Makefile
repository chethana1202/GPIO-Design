#Makefile

APB_RTL = ../rtl/apb_slave_interface.v
APB_LIB = apb
APB_COVOP = -coveropt 3 +cover +acc
APB_TB = ../tb/apb_slave_interface_tb.v
APB_VSIMOPT = -coverage -vopt apb.apb_slave_interface_tb
APB_VSIMCOV = coverage save -onexit -codeAll apbcov
APB_VSIMBATCH = -c -do "$(APB_VSIMCOV); run -all; exit"
APB_VSIMBATCHWAVE = -c -do  " log -r /* ;run -all; exit"

apb_lib:
	vlib $(APB_LIB)
	vmap work $(APB_LIB)

apb_tb:
	vlog -work apb $(APB_COVOP) $(APB_RTL) $(APB_TB)
	vsim $(APB_VSIMOPT) $(APB_VSIMBATCH)

apb_wave:
	vsim  $(APB_VSIMOPT) $(APB_VSIMBATCHWAVE) -wlf wave_file1.wlf -l test.log
	vsim -view wave_file1.wlf

apb_report:
	vcover report -details -codeAll -html apbcov

apb_run:
	clean library apb_tb report html

apb_html:
	firefox covhtmlreport/index.html&



IO_RTL = ../rtl/io_interface.v
IO_LIB = io
IO_COVOP = -coveropt 3 +cover +acc
IO_TB = ../tb/io_interface_tb.v
IO_VSIMOPT = -coverage -vopt io.io_interface_tb
IO_VSIMCOV = coverage save -onexit -codeAll iocov
IO_VSIMBATCH = -c -do "$(IO_VSIMCOV); run -all; exit"
IO_VSIMBATCHWAVE = -c -do  " log -r /* ;run -all; exit"

io_lib:
	vlib $(IO_LIB)
	vmap work $(IO_LIB)

io_tb:
	vlog -work io $(IO_COVOP) $(IO_RTL) $(IO_TB)
	vsim $(IO_VSIMOPT) $(IO_VSIMBATCH)

io_wave:
	vsim  $(IO_VSIMOPT) $(IO_VSIMBATCHWAVE) -wlf wave_file2.wlf -l test.log
	vsim -view wave_file2.wlf

io_report:
	vcover report -details -codeAll -html iocov

io_run:
	clean library io_tb report html

io_html:
	firefox covhtmlreport/index.html&



AUX_RTL = ../rtl/aux_interface.v
AUX_LIB = auxi
AUX_COVOP = -coveropt 3 +cover +acc
AUX_TB = ../tb/aux_interface_tb.v
AUX_VSIMOPT = -coverage -vopt auxi.aux_interface_tb
AUX_VSIMCOV = coverage save -onexit -codeAll auxicov
AUX_VSIMBATCH = -c -do "$(AUX_VSIMCOV); run -all; exit"
AUX_VSIMBATCHWAVE = -c -do  " log -r /* ;run -all; exit"

aux_lib:
	vlib $(AUX_LIB)
	vmap work $(AUX_LIB)

aux_tb:
	vlog -work auxi $(AUX_COVOP) $(AUX_RTL) $(AUX_TB)
	vsim $(AUX_VSIMOPT) $(AUX_VSIMBATCH)

aux_wave:
	vsim  $(AUX_VSIMOPT) $(AUX_VSIMBATCHWAVE) -wlf wave_file3.wlf -l test.log
	vsim -view wave_file3.wlf

aux_report:
	vcover report -details -codeAll -html auxicov

aux_run:
	clean library aux_tb report html

aux_html:
	firefox covhtmlreport/index.html&



REG_RTL = ../rtl/register.v
REG_LIB = reg
REG_COVOP = -coveropt 3 +cover +acc
REG_TB = ../tb/register_tb.v
REG_VSIMOPT = -coverage -vopt reg.register_tb
REG_VSIMCOV = coverage save -onexit -codeAll regcov
REG_VSIMBATCH = -c -do "$(REG_VSIMCOV); run -all; exit"
REG_VSIMBATCHWAVE = -c -do  " log -r /* ;run -all; exit"

reg_lib:
	vlib $(REG_LIB)
	vmap work $(REG_LIB)

reg_tb:
	vlog -work reg $(REG_COVOP) $(REG_RTL) $(REG_TB)
	vsim $(REG_VSIMOPT) $(REG_VSIMBATCH)

reg_wave:
	vsim  $(REG_VSIMOPT) $(REG_VSIMBATCHWAVE) -wlf wave_file4.wlf -l test.log
	vsim -view wave_file4.wlf

reg_report:
	vcover report -details -codeAll -html regcov

reg_run:
	clean library reg_tb report html

reg_html:
	firefox covhtmlreport/index.html&



TOP_RTL = ../rtl/*.v
TOP_LIB = top
TOP_COVOP = -coveropt 3 +cover +acc
TOP_TB = ../tb/gpio_top_tb.v
TOP_VSIMOPT = -coverage -vopt top.gpio_top_tb
TOP_VSIMCOV = coverage save -onexit -codeAll topcov
TOP_VSIMBATCH = -c -do "$(TOP_VSIMCOV); run -all; exit"
TOP_VSIMBATCHWAVE = -c -do  " log -r /* ;run -all; exit"

top_lib:
	vlib $(TOP_LIB)
	vmap work $(TOP_LIB)

top_tb:
	vlog -work top $(TOP_COVOP) $(TOP_RTL) $(TOP_TB)
	vsim $(TOP_VSIMOPT) $(TOP_VSIMBATCH)

top_wave:
	vsim  $(TOP_VSIMOPT) $(TOP_VSIMBATCHWAVE) -wlf wave_file5.wlf -l test.log
	vsim -view wave_file5.wlf

top_report:
	vcover report -details -codeAll -html topcov

top_run:
	clean library top_tb report html

top_html:
	firefox covhtmlreport/index.html&


clean:
	rm -rf modelsim.ini transcript cov* apbcov iocov auxicov regcov topcov
	rm -rf $(APB_LIB) $(IO_LIB) $(AUX_LIB) $(REG_LIB) $(TOP_LIB)
	clear



help:
	@echo ========================================================================================================
	@echo " USAGE     => make target "
	@echo " clean     => clean the earlier log and intermediate files "
	@echo " library   => create library and logical mapping "
	@echo " run_tb    => to compile the RTL, TB and simulate the RTL using TB in batch mode "
	@echo " run       => to clean, create library, logical mapping, compile and simulate the RTL in batch mode "
	@echo " report    => to create the html coverage report from the coverage database file "
	@echo " html      => to display the html report in browser "
	@echo " view_wave => to view the waveform "
	@echo " apb_tb    => to compile apb_slave_interface RTL, TB and simulate in batch mode "
	@echo ========================================================================================================
