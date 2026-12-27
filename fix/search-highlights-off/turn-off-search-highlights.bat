@echo off
setlocal
title Fix: Search highlights
rem ------------------------------------------------------------------
rem  Turns off "Search highlights": the changing picture in the
rem  taskbar search box, and the holidays and trending searches
rem  in the search panel.
rem  This script:
rem    1. notes the old value in search-highlights-backup.txt
rem       next to this file
rem    2. sets IsDynamicSearchBoxEnabled = 0 for your user
rem       account
rem  If the picture is still there afterwards, sign out and in
rem  again. Searching itself works as before.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v IsDynamicSearchBoxEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Search highlights (picture in the search box):
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0search-highlights-backup.txt" (>"%~dp0search-highlights-backup.txt" echo %OLD%)
reg add "%KEY%" /v IsDynamicSearchBoxEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Search highlights is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  If the picture is still there, sign out and in again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
