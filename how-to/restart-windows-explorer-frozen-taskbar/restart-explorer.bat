@echo off
setlocal
title Restart Explorer
rem ------------------------------------------------------------------
rem  Restarts Windows Explorer: the program that draws the taskbar,
rem  the Start menu and the desktop icons. Use it when the taskbar is
rem  frozen, the Start button does nothing, or the desktop icons are
rem  gone. It is much faster than restarting the PC.
rem  Your open programs and documents keep running. Only open folder
rem  windows are closed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Restarting Windows Explorer...
echo  (the taskbar disappears for a moment, that is normal)
echo.
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul
rem --- Start it again, unless Windows already did ---
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul || start "" explorer.exe
timeout /t 4 /nobreak >nul

rem --- Check that it is running again ---
set "RC=1"
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul && set "RC=0"
if "%RC%"=="0" echo  PASS: Windows Explorer is running again.
if "%RC%"=="1" echo  FAIL: Explorer did not start. Press Ctrl+Shift+Esc, File, Run new task, type explorer.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%
