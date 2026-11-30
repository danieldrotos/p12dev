@echo off

set "TERM_EXE="

set "TT=%ProgramFiles%\teraterm5\ttermpro.exe"
set "T1=%ProgramFiles(x86)%\teraterm5\ttermpro.exe"
set "T2=%ProgramFiles%\teraterm\ttermpro.exe"
set "T3=%ProgramFiles(x86)%\teraterm\ttermpro.exe"

if exist "%TT%" (
  set "TERM_EXE=%ProgramFiles%\teraterm5\ttermpro.exe"
) else if exist "%T1%" (
  set "TERM_EXE=%ProgramFiles(x86)%\teraterm5\ttermpro.exe"
) else if exist "%T2%" (
  set "TERM_EXE=%ProgramFiles%\teraterm\ttermpro.exe"
) else if exist "%T3%" (
  set "TERM_EXE=%ProgramFiles(x86)%\teraterm\ttermpro.exe"
) else (
  echo "No TeraTerm found!"
  pause
  exit /b 1
)

start "UART" "%TERM_EXE%" /W=UART /T=1 telnet://localhost:5555
start "cmd1" "%TERM_EXE%" /W=cmd1 /T=1 telnet://localhost:6666
start "cmd2" "%TERM_EXE%" /W=cmd2 /T=1 telnet://localhost:6666

set arg1=%1

ucsim_p1516 -t2 -Z6666 -S uart=0,port=5555 -I if=rom[0xffff] -g -e "uart0_check_often=1" sw/pmon/pmon %arg1%
