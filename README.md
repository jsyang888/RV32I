# RV32I on Basys 3

This is the starting point for a single-cycle core and later a five-stage pipeline.
The current design top is the immediate generator, not a complete CPU.

## First build (Windows)

Install Vivado 2026.1 with Artix-7 support. From PowerShell, preferably in a short path:

    git clone https://github.com/jsyang888/RV32I.git
    cd RV32I
    .\setup.cmd

If Vivado is installed elsewhere, set $env:VIVADO_BAT to the full path of vivado.bat before running setup.
Look for "PASS: imm_gen (7 checks)" and open build/RV32I.xpr.
The target part is xc7a35tcpg236-1. To see waveforms, choose Run Simulation > Run Behavioral Simulation.

## Work together

Keep one clone per person. Start each module from an updated main:

    git switch main
    git pull --ff-only
    git switch -c feature/alu

Put synthesizable modules in rtl/ and self-checking tests in tb/.
Use the types in rtl/rv32i_pkg.sv for ALU, immediate and writeback selection.
The enum values are sequential from zero; agree on any encoding changes before editing them.

Close the project and rerun setup after adding or pulling new .sv files.
It rebuilds the local project settings from scripts/create_project.tcl and runs imm_gen_tb.
For another module, set its testbench as top in Simulation Sources and run behavioral simulation.
Keep project settings in Tcl and edit the source files in place, never copies inside build/.

    git add rtl/alu.sv tb/alu_tb.sv
    git commit -m "Implement ALU and verify its operations"
    git push -u origin feature/alu

Open a pull request to main, include the simulation result, and ask the other developer to review.
Use a separate branch such as feature/regfile for parallel work.
