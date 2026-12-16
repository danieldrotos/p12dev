@echo off

set "TERM_EXE="

if exist "%ProgramW6432%\teraterm5\ttermpro.exe" set "TERM_EXE=%ProgramW6432%\teraterm5\ttermpro.exe"
if exist "C:\Program Files\teraterm5\ttermpro.exe" set "TERM_EXE=C:\Program Files\teraterm5\ttermpro.exe"
if exist "C:\Program Files (x86)\teraterm5\ttermpro.exe" set "TERM_EXE=C:\Program Files (x86)\teraterm5\ttermpro.exe"
if exist "%ProgramW6432%\teraterm\ttermpro.exe" set "TERM_EXE=%ProgramW6432%\teraterm\ttermpro.exe"
if exist "C:\Program Files\teraterm\ttermpro.exe" set "TERM_EXE=C:\Program Files\teraterm\ttermpro.exe"
if exist "C:\Program Files (x86)\teraterm\ttermpro.exe" set "TERM_EXE=C:\Program Files (x86)\teraterm\ttermpro.exe"

if not "%TERM_EXE%"=="" goto found

echo No TeraTerm found!
pause
exit /b 1

:found
start "UART" "%TERM_EXE%" /W=UART /T=1 telnet://localhost:5555
start "cmd1" "%TERM_EXE%" /W=cmd1 /T=1 telnet://localhost:6666
start "cmd2" "%TERM_EXE%" /W=cmd2 /T=1 telnet://localhost:6666

set arg1=%1

cls
ucsim_p1516 -t2 -Z6666 -S uart=0,port=5555 -I if=rom[0xffff] -g -e "uart0_check_often=1" sw/pmon/pmon %arg1% %arg2%
