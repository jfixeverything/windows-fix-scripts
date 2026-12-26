@echo off
setlocal
title Fix: Windows cannot find a program that is there
rem ------------------------------------------------------------------
rem  Looks in "Image File Execution Options" for Debugger entries that
rem  point at a program that does not exist, and removes only those.
rem  Such an entry makes Windows refuse to start the named program.
rem  Entries whose debugger program exists are left alone.
rem  A backup of the whole key is saved next to this file.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-ifeo-log.txt"
set "KEY=HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "Windows cannot find ..." for a program that exists
echo.
echo  Debugger entries on this PC:
powershell -NoProfile -Command "$base='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'; $bad=0; foreach ($k in Get-ChildItem $base -ErrorAction SilentlyContinue) { $d=(Get-ItemProperty $k.PSPath -Name Debugger -ErrorAction SilentlyContinue).Debugger; if ($d) { $exe=$d.Trim(); if ($exe.StartsWith([char]34)) { $exe=$exe.Split([char]34)[1] }; $ok=(Test-Path -LiteralPath $exe) -or (Get-Command $exe -ErrorAction SilentlyContinue) -or (Get-Command $exe.Split(' ')[0] -ErrorAction SilentlyContinue); if ($ok) { Write-Output ('   KEEP    ' + $k.PSChildName + '  ->  ' + $d + '   (that program exists)') } else { $bad++; Write-Output ('   BROKEN  ' + $k.PSChildName + '  ->  ' + $d) } } }; if ($bad -eq 0) { Write-Output '   No broken entries found.' }"
echo.
echo  This script will:
echo    1. Save a backup of the Image File Execution Options key next to this file
echo    2. Remove every entry marked BROKEN (its debugger program does not exist)
echo    3. Leave every entry marked KEEP alone
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
reg export "%KEY%" "%~dp0ifeo-backup.reg" /y >nul
echo  Backup saved: ifeo-backup.reg
rem --- Each entry is written to ifeo-before.txt just before it is removed, so undo.bat can put it back ---
powershell -NoProfile -Command "$base='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'; $bad=0; foreach ($k in Get-ChildItem $base -ErrorAction SilentlyContinue) { $d=(Get-ItemProperty $k.PSPath -Name Debugger -ErrorAction SilentlyContinue).Debugger; if ($d) { $exe=$d.Trim(); if ($exe.StartsWith([char]34)) { $exe=$exe.Split([char]34)[1] }; $ok=(Test-Path -LiteralPath $exe) -or (Get-Command $exe -ErrorAction SilentlyContinue) -or (Get-Command $exe.Split(' ')[0] -ErrorAction SilentlyContinue); if ($ok) { Write-Output ('   KEEP    ' + $k.PSChildName + '  ->  ' + $d + '   (that program exists)') } else { $bad++; Add-Content -LiteralPath '%~dp0ifeo-before.txt' -Value ($k.PSChildName + '|' + $d); Remove-ItemProperty $k.PSPath -Name Debugger -Force; Write-Output ('   Removed the Debugger entry for ' + $k.PSChildName) } } }; " > "%TEMP%\fix-ifeo-out.txt" 2>&1
type "%TEMP%\fix-ifeo-out.txt"
type "%TEMP%\fix-ifeo-out.txt" >> "%LOG%"
del "%TEMP%\fix-ifeo-out.txt" >nul 2>&1

set "RESULT=FAIL"
powershell -NoProfile -Command "$base='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'; $bad=0; foreach ($k in Get-ChildItem $base -ErrorAction SilentlyContinue) { $d=(Get-ItemProperty $k.PSPath -Name Debugger -ErrorAction SilentlyContinue).Debugger; if ($d) { $exe=$d.Trim(); if ($exe.StartsWith([char]34)) { $exe=$exe.Split([char]34)[1] }; $ok=(Test-Path -LiteralPath $exe) -or (Get-Command $exe -ErrorAction SilentlyContinue) -or (Get-Command $exe.Split(' ')[0] -ErrorAction SilentlyContinue); if ($ok) { $null=0 } else { $bad++; $null=0 } } }; if ($bad -gt 0) { exit 1 } else { exit 0 }"
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: no broken Debugger entries are left. Start your program again.
if "%RESULT%"=="FAIL" echo  FAIL: an entry could not be removed. See fix-ifeo-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
