@echo off
setlocal
title Undo: clock will not sync (0x80070426)
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the Windows Time service back to how it was before fix.bat
rem  ran: its old start setting, and stopped again if it was stopped.
rem  It reads this from time-sync-before.txt, which fix.bat saved next
rem  to itself. The clock itself is not changed back: it keeps the time
rem  it has now.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0undo-time-sync-log.txt"
set "BEFORE=%~dp0time-sync-before.txt"

rem --- Without the saved file there is nothing to put back ---
if not exist "%BEFORE%" goto nothing

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

rem --- Read the old settings that fix.bat saved ---
rem --- START_TYPE: 2 = Automatic, 3 = Manual, 4 = Disabled.  STATE: 1 = stopped ---
set "OLDSTART="
set "OLDSTATE="
set "DELAYED=0"
for /f "tokens=3" %%a in ('findstr /c:"START_TYPE" "%BEFORE%"') do set "OLDSTART=%%a"
for /f "tokens=3" %%a in ('findstr /c:"STATE" "%BEFORE%"') do set "OLDSTATE=%%a"
findstr /c:"DELAYED" "%BEFORE%" >nul 2>&1
if not errorlevel 1 set "DELAYED=1"
set "MODE="
set "MODETEXT="
if "%OLDSTART%"=="2" set "MODE=auto"
if "%OLDSTART%"=="2" set "MODETEXT=Automatic"
if "%OLDSTART%"=="2" if "%DELAYED%"=="1" set "MODE=delayed-auto"
if "%OLDSTART%"=="3" set "MODE=demand"
if "%OLDSTART%"=="3" set "MODETEXT=Manual"
if "%OLDSTART%"=="4" set "MODE=disabled"
if "%OLDSTART%"=="4" set "MODETEXT=Disabled"
if not defined MODE goto unreadable

echo.
echo  Undo: the fix for "The service has not been started. (0x80070426)"
echo.
echo  Before the fix, the Windows Time service was set to: %MODETEXT%
if "%OLDSTATE%"=="1" echo  and it was stopped.
if not "%OLDSTATE%"=="1" echo  and it was running.
echo.
echo  This script will:
echo    1. Set the Windows Time service back to %MODETEXT%
if "%OLDSTATE%"=="1" echo    2. Stop the service, because it was stopped before the fix
if not "%OLDSTATE%"=="1" echo    2. Leave the service running, because it was running before the fix
echo.
echo  The clock is not changed back. It keeps the time it has now.
if "%OLDSTATE%"=="1" echo  After this undo, the clock does not synchronize again, the same as before the fix.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started > "%LOG%"
type "%BEFORE%" >> "%LOG%"

if "%OLDSTATE%"=="1" net stop w32time /y >> "%LOG%" 2>&1
sc config w32time start= %MODE% >> "%LOG%" 2>&1

rem --- Check the result ---
set "RESULT=PASS"
sc qc w32time | find "START_TYPE" | find ": %OLDSTART% " >nul
if errorlevel 1 set "RESULT=FAIL"
set "NOWSTOPPED=0"
sc query w32time | find "STOPPED" >nul
if not errorlevel 1 set "NOWSTOPPED=1"
if "%OLDSTATE%"=="1" if "%NOWSTOPPED%"=="0" set "RESULT=FAIL"
rem --- The saved file is used up now. A later run of fix.bat saves a new one. ---
if "%RESULT%"=="PASS" del "%BEFORE%" >nul 2>&1
echo.
if "%RESULT%"=="PASS" echo  PASS: the Windows Time service is back to how it was before the fix: %MODETEXT%.
if "%RESULT%"=="FAIL" echo  FAIL: the service could not be put back. See undo-time-sync-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: time-sync-before.txt is not next to this file. The fix was
echo  not run from this folder, or it was already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

:unreadable
echo.
echo  FAIL: time-sync-before.txt could not be read. Nothing was changed.
echo  You can set the service by hand: press Win+R, type services.msc,
echo  double-click Windows Time and choose the Startup type.
echo.
if "%AUTO%"=="0" pause
exit /b 1
