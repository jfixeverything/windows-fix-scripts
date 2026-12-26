@echo off
setlocal
title Undo: hosts file is blocking a website
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts your hosts file back exactly as it was before fix.bat ran,
rem  including the lines that the fix removed.
rem  It reads it from hosts-before.txt, the copy that fix.bat saved next
rem  to this file. If that copy is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "HOSTS=%SystemRoot%\System32\drivers\etc\hosts"
set "BK=%~dp0hosts-before.txt"
if not exist "%BK%" goto nothing

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: put the hosts file back as it was before the fix
echo.
echo  Active lines in the copy saved before the fix:
powershell -NoProfile -Command "Get-Content -LiteralPath $env:BK | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') } | ForEach-Object { '    ' + $_ }"
echo.
echo  This script will:
echo    1. Replace the hosts file with that saved copy
echo    2. Clear the DNS cache
echo.
echo  The websites that those lines block will be blocked again.
echo.
if "%AUTO%"=="0" pause

attrib -r -s -h "%HOSTS%" >nul 2>&1
copy /y "%BK%" "%HOSTS%" >nul 2>&1
ipconfig /flushdns >nul 2>&1

rem --- Check: is the hosts file now the same as the saved copy? ---
set "RESULT=PASS"
fc /b "%BK%" "%HOSTS%" >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the hosts file is back as it was before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the hosts file could not be replaced. Your antivirus may be protecting it.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: hosts-before.txt is not next to this file,
echo  so the fix was not run from this folder. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
