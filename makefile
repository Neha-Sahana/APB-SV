all:
	clear
	clear
	clear
	rm -rf work/ transcript
	vlog -sv +acc +cover +fcover -l apb.log apb_top.sv
	clear
	clear
	clear
	vsim -vopt work.top -voptargs=+acc=npr -assertdebug -l apb.log -coverage -c -do "coverage save -onexit -assert -directive -cvg -codeAll apb.ucdb; run -all; exit"""
