@echo off
setlocal
title Force close
rem ------------------------------------------------------------------
rem  Closes a program that hangs and does not react to the X.
rem  You type part of its name. It shows what it found, asks you to
rem  confirm, and then ends those programs by force.
rem  Anything you had not saved in that program is lost.
rem  It refuses to touch the parts of Windows itself.
rem  No administrator rights needed for your own programs.
rem  Usage: double-click.
rem  /auto = closes Notepad without asking. Only for testing this file.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "NAME=notepad"
echo.
echo  Force close a program
echo.
if "%AUTO%"=="0" set /p "NAME=  Part of the program's name (for example: chrome): "
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the program is closed.
if "%RC%"=="1" echo  FAIL: something is still running. Try again as administrator.
if "%RC%"=="2" echo  Nothing was closed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$name = "$env:NAME".Trim() -replace '\.exe$', ''
if ($name.Length -lt 3) { '  Type at least three letters of the name.'; exit 2 }
$windows = 'System','Idle','smss','csrss','wininit','winlogon','services','lsass','svchost','dwm','fontdrvhost','explorer','Registry','MsMpEng'
$found = @(Get-Process | Where-Object { $_.ProcessName -like "*$name*" -and $_.Id -ne $PID })
$skip = @($found | Where-Object { $windows -contains $_.ProcessName })
$found = @($found | Where-Object { $windows -notcontains $_.ProcessName })
foreach ($p in $skip) { "  Left alone, Windows needs it: $($p.ProcessName)" }
if (-not $found) { "  No running program has '$name' in its name."; exit 2 }
'  Found:'
foreach ($p in $found) {
  $state = if ($p.MainWindowHandle -ne 0 -and -not $p.Responding) { 'NOT RESPONDING' } else { 'running' }
  '   {0,-22} id {1,-6} {2,-15} {3}' -f ($p.ProcessName + '.exe'), $p.Id, $state, $p.MainWindowTitle
}
''
if ($env:AUTO -ne '1') {
  $answer = Read-Host '  Close these by force? Unsaved work in them is lost. Type Y and press Enter'
  if ($answer -notmatch '^[yY]') { exit 2 }
}
$found | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
$left = @(Get-Process -Id $found.Id -ErrorAction SilentlyContinue)
if ($left) { exit 1 } else { exit 0 }
