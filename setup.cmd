@echo off
setlocal
cd /d "%~dp0"
if not defined VIVADO_BAT set "VIVADO_BAT=C:\AMDDesignTools\2026.1\Vivado\bin\vivado.bat"
if not exist "%VIVADO_BAT%" (
    echo Set VIVADO_BAT to the full path of vivado.bat.
    exit /b 1
)
call "%VIVADO_BAT%" -mode batch -source scripts/create_project.tcl -tclargs test
if errorlevel 1 exit /b 1
findstr /L /C:"PASS: imm_gen" build\RV32I.sim\sim_1\behav\xsim\simulate.log >nul
if errorlevel 1 exit /b 1
echo PASS: Open build\RV32I.xpr in Vivado.
