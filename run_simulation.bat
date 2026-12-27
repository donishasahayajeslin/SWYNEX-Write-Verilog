@echo off
if not exist results mkdir results
iverilog -o results\controller_test.vvp src\digital_controller.v sim\tb_digital_controller.v
if errorlevel 1 exit /b 1
vvp results\controller_test.vvp > results\simulation-log.txt
type results\simulation-log.txt
pause
