@echo off
setlocal
title Restore point
rem ------------------------------------------------------------------
rem  Makes a restore point right now: a snapshot of the Windows system
rem  files, drivers and settings that you can go back to with System
rem  Restore if a later change breaks something.
rem  A restore point is not a backup of your documents and photos.
rem  It switches System Protection on for the Windows drive if it is
rem  off. Windows normally refuses a second restore point within 24
rem  hours; this file lifts that limit for a moment and puts it back.
rem  Usage: double-click.
rem  /auto = no questions: names the point "Before changes".
rem          Only meant for testing this file.
rem ------------------------------------------------------------------
set "RP_AUTO=0"
if /i "%~1"=="/auto" set "RP_AUTO=1"

rem --- Where this file notes which restore point it made, for the undo file ---
set "RP_MADE=%~dp0restore-point-made.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%RP_AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%RP_AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Make a restore point
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the restore point is made. To go back to it later, open System Restore (rstrui).
if not "%RC%"=="0" echo  FAIL: no restore point was made. See the lines above.
echo  Restart needed: no
echo.
if "%RP_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$auto = $env:RP_AUTO -eq '1'
$name = 'Before changes'
if (-not $auto) { $t = (Read-Host '  Name for the restore point (or just press Enter for "Before changes")').Trim(); if ($t) { $name = $t } }
$key = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore'
$old = (Get-ItemProperty $key -ErrorAction SilentlyContinue).SystemRestorePointCreationFrequency
try {
  # Protection on for the Windows drive (does nothing if it is on already)
  Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction Stop
  # Lift the one-per-24-hours limit for this one restore point
  Set-ItemProperty $key SystemRestorePointCreationFrequency 0 -Type DWord
  ''
  '  Working... this takes up to a minute.'
  Checkpoint-Computer -Description $name -RestorePointType MODIFY_SETTINGS -ErrorAction Stop -WarningAction SilentlyContinue
} catch { ''; "  $($_.Exception.Message)" }
finally {
  if ($null -eq $old) { Remove-ItemProperty $key SystemRestorePointCreationFrequency -ErrorAction SilentlyContinue }
  else { Set-ItemProperty $key SystemRestorePointCreationFrequency $old -Type DWord }
}
$all = @(Get-ComputerRestorePoint -ErrorAction SilentlyContinue)
''
'  Restore points on this PC:'
foreach ($p in $all) { '     {0}   {1}' -f $p.ConvertToDateTime($p.CreationTime).ToString('yyyy-MM-dd HH:mm'), $p.Description }
if (-not $all) { '     (none)' }
$new = $all | Where-Object { $_.Description -eq $name -and $_.ConvertToDateTime($_.CreationTime) -gt (Get-Date).AddMinutes(-10) }
# Note which restore point this file made, next to this file, so the undo file can remove exactly that one
foreach ($p in $new) { if ($env:RP_MADE) { Add-Content -LiteralPath $env:RP_MADE -Value ('{0}|{1}|{2}' -f $p.SequenceNumber, $p.CreationTime, $p.Description) -ErrorAction SilentlyContinue } }
if ($new) { exit 0 } else { exit 1 }
