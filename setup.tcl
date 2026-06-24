set DESIGN "Matrix_Multiply_Unit"
set NETLIST "../../../Synthesis/outputs/${DESIGN}_netlist.v"
set SDC "../../../Synthesis/outputs/${DESIGN}_syn.sdc"

set LIB_PATH "/home/binh/PDK45nm/freepdk-45nm"
set LEF_FILE [list "${LIB_PATH}/rtk-tech.lef" "${LIB_PATH}/stdcells.lef"]

#basic setup 
set init_verilog $NETLIST  
set init_top_cell $DESIGN
set init_lef_file $LEF_FILE

set init_mmmc_file "/home/binh/projects/innovus/deep_learning_accelerator/PnR/Matrix_Multiply_Unit/inputs/mmmc.tcl"
set init_pwr_net "VDD"
set init_gnd_net "VSS"
init_design

setNanoRouteMode -routeTopRoutingLayer 10


#Floorplanning
floorPlan -r 0.8 0.60 10 10 10 10


puts "======================END INIT================================"
puts "=============================================================="



