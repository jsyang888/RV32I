set root [file dirname [file dirname [file normalize [info script]]]]
set out [file join $root build]
file mkdir $out
cd $out
create_project -force RV32I $out -part xc7a35tcpg236-1
foreach {folder pattern fileset} {rtl *.sv sources_1 tb *.sv sim_1 constraints *.xdc constrs_1} {
    set files [glob -nocomplain -directory [file join $root $folder] $pattern]
    if {[llength $files]} {
        add_files -norecurse -fileset $fileset $files
    }
}
close_project
