# RV32I on Basys 3

Use Vivado 2026.1 with Artix-7 support (xc7a35tcpg236-1).
Each collaborator creates a local project from PowerShell:

    git clone https://github.com/jsyang888/RV32I.git
    cd RV32I
    .\setup.cmd

If needed, set $env:VIVADO_BAT to the full path of vivado.bat before setup.
Open build/RV32I.xpr. The initial project is empty.

Put design .sv files in rtl/, simulation .sv files in tb/, and .xdc files in constraints/.
Close Vivado and rerun setup after adding or pulling new files.
Setup recreates the local project settings from scripts/create_project.tcl.
Keep source files outside build/ and share them through Git.
