@echo off
setlocal
title Disk check
rem ------------------------------------------------------------------
rem  Checks drive C: for file system errors with chkdsk, the checker
rem  that is part of Windows, and tells you the result in one line.
rem  This is the read-only check: it looks, and repairs nothing. You
rem  can keep working while it runs. It takes a few minutes.
rem  The full chkdsk text is saved on the desktop as disk-check.txt.
rem  If it finds problems it tells you the repair command. It does
rem  not start a repair by itself.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
if not defined OUT set "OUT=%USERPROFILE%\Desktop\disk-check.txt"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Checking drive C: (read-only, nothing is changed)
echo  This takes a few minutes. Please wait...
echo.
chkdsk C: > "%OUT%" 2>&1
set "CHK=%errorlevel%"

rem --- chkdsk answers with a number: 0 = no errors, 2 or 3 = problems ---
if "%CHK%"=="0" echo  RESULT: no problems found on drive C:.
if "%CHK%"=="0" goto saved
echo  RESULT: chkdsk found problems on drive C:.
echo.
echo  What to do: back up your important files first. Then open a
echo  Command Prompt as administrator, type   chkdsk C: /f
echo  answer Y, and restart the PC. The repair runs before Windows starts.
:saved
echo.
set "RC=1"
if exist "%OUT%" set "RC=0"
if "%RC%"=="0" echo  PASS: the full report is on the desktop as disk-check.txt.
if "%RC%"=="1" echo  FAIL: the report could not be saved.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
