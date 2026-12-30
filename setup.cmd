@echo off
setlocal
cd /d "%~dp0"
if not defined VIVADO_BAT set "VIVADO_BAT=C:\AMDDesignTools\2026.1\Vivado\bin\vivado.bat"
if not exist "%VIVADO_BAT%" (
    echo Set VIVADO_BAT to the full path of vivado.bat.
    exit /b 1
)
call "%VIVADO_BAT%" -mode batch -source scripts/create_project.tcl
if errorlevel 1 exit /b 1
echo Open build\RV32I.xpr in Vivado.
