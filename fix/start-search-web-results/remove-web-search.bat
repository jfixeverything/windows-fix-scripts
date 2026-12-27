@echo off
setlocal
title Fix: Web results in Start
rem ------------------------------------------------------------------
rem  Removes the web results (Bing) from the Start menu search,
rem  so that search only shows what is on this PC.
rem  This script:
rem    1. notes the old value in web-search-backup.txt next to
rem       this file
rem    2. sets the policy DisableSearchBoxSuggestions = 1 for
rem       your user account
rem  Sign out and in again (or restart) for it to take effect.
rem  Run it while signed in as the user who wants this.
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
set "KEY=HKCU\Software\Policies\Microsoft\Windows\Explorer"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DisableSearchBoxSuggestions 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Web results in Start menu search:
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0web-search-backup.txt" (>"%~dp0web-search-backup.txt" echo %OLD%)
reg add "%KEY%" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: web results are switched off for Start menu search.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
