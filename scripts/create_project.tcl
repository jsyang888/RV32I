set root [file dirname [file dirname [file normalize [info script]]]]
set out [file join $root build]
file mkdir $out
cd $out
create_project -force RV32I $out -part xc7a35tcpg236-1
set_property target_language Verilog [current_project]
add_files -norecurse [glob [file join $root rtl *.sv]]
add_files -fileset sim_1 -norecurse [glob [file join $root tb *.sv]]
set_property top imm_gen [get_filesets sources_1]
set_property top imm_gen_tb [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
if {[info exists argc] && $argc > 0 && [lindex $argv 0] eq "test"} {
    launch_simulation -mode behavioral
    close_sim
}
