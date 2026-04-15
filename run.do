vlib work
vlog *.*v
vsim -voptargs=+acc work.TOP_TB
do wave.do
run -all