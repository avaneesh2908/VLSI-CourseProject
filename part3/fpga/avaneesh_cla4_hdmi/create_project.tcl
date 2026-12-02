# Vivado: Tools -> Run Tcl Script... -> pick this file. Creates the project next to this script.
set here [file dirname [file normalize [info script]]]
create_project avaneesh_cla4_hdmi $here/vivado -part xc7s50csga324-1 -force
add_files [glob $here/src/*.v]
add_files -fileset constrs_1 $here/constr/boolean_hdmi.xdc
set_property top fpga_cla4_hdmi_top [current_fileset]
update_compile_order -fileset sources_1
