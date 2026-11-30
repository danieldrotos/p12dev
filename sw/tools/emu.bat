@echo off

set "TT=%ProgramFiles%\teraterm5\ttermpro.exe"
set "T1=%ProgramFiles(x86)%\teraterm5\ttermpro.exe"
set "T2=%ProgramFiles%\teraterm\ttermpro.exe"
set "T3=%ProgramFiles(x86)%\teraterm\ttermpro.exe"

if exist "%TT%" (
	start "UART" "%TT%" /W=UART /T=1 telnet://localhost:5555
) else if exist "%T1%" (
	start "UART" "%T1%" /W=UART /T=1 telnet://localhost:5555
) else if exist "%T2%" (
	start "UART" "%T2%" /W=UART /T=1 telnet://localhost:5555
) else if exist "%T3%" (
	start "UART" "%T3%" /W=UART /T=1 telnet://localhost:5555
) else (
	echo "No TeraTerm found!"
	pause
)

set arg1=%1

ucsim_p1516 -t2 -z6666 -S uart=0,port=5555 -I if=rom[0xffff] -g -e "uart0_check_often=1" -u n4ddr sw/pmon/pmon %arg1%
