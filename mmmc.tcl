set LIB_PATH "/home/binh/PDK45nm/freepdk-45nm"
set DESIGN "Matrix_Multiply_Unit"
set NETLIST "../../../Synthesis/outputs/${DESIGN}_netlist.v"
set SDC "../../../Synthesis/outputs/${DESIGN}_syn.sdc"

#lib set
create_library_set -name lib_wc -timing "$LIB_PATH/stdcells-wc.lib"
create_library_set -name lib_bc -timing "$LIB_PATH/stdcells-bc.lib"

#rc corner
create_rc_corner -name rc_typ -cap_table "$LIB_PATH/rtk-typical.captable"
#delay corner 
create_delay_corner -name delay_wc -library_set lib_wc -rc_corner rc_typ
create_delay_corner -name delay_bc -library_set lib_bc -rc_corner rc_typ

#constrain mode 
create_constraint_mode -name cons_func -sdc_file $SDC

#analysis view
create_analysis_view -name view_setup -constraint_mode cons_func -delay_corner delay_wc
create_analysis_view -name view_hold -constraint_mode cons_func -delay_corner delay_bc

#set analysis view 
set_analysis_view -setup view_setup -hold view_hold
