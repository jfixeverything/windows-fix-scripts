@echo off
setlocal
title Undo: Restore point
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Removes the restore point that the how-to file made, and only that
rem  one. It finds it through restore-point-made.txt, which the how-to
rem  saved next to itself. If that file is not here, it changes nothing.
rem  Other restore points are left alone. System Protection stays on:
rem  switching it off would delete every restore point on the PC.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "RP_MADE=%~dp0restore-point-made.txt"

rem --- Without the note from the how-to there is nothing to remove ---
if exist "%RP_MADE%" goto havefile
echo.
echo  Undo: Restore point
echo.
echo  NOTHING TO UNDO: restore-point-made.txt was not found next to this file.
echo  The how-to did not make a restore point from this folder, or it was removed already.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: Restore point
echo.
echo  This script will remove the restore point that the how-to made:
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
set "RP_MODE=show"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[-1]"
if errorlevel 1 goto gone
echo.
echo  Other restore points are left alone. System Protection stays on.
echo  After this you can no longer go back to that restore point.
echo.
if "%AUTO%"=="0" pause

set "RP_MODE=apply"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[-1]"
if errorlevel 1 goto fail
rem --- The note has been used; remove it ---
del /f /q "%RP_MADE%" >nul 2>&1
echo.
echo  PASS: the restore point that the how-to made is removed.
echo  To switch System Protection off as well, do it by hand: press Win+R,
echo  type SystemPropertiesProtection, choose Configure. That deletes ALL
echo  restore points, so only do it if you are sure.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:gone
echo     (it is not on this PC any more)
echo.
echo  NOTHING TO UNDO: the restore point that the how-to made is gone already.
echo.
if "%AUTO%"=="0" pause
exit /b 0

:fail
echo.
echo  FAIL: the restore point could not be removed. Nothing else was changed.
echo  To remove it by hand: press Win+R, type SystemPropertiesProtection,
echo  choose Configure, then Delete. That deletes ALL restore points.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

#POWERSHELL-PART#
# Each line of the note is: number of the restore point | when it was made | its name
$want = @{}
foreach ($line in Get-Content -LiteralPath $env:RP_MADE) {
  $p = $line -split '\|', 3
  if ($p.Count -eq 3 -and $p[0] -match '^\d+$') { $want[$p[0]] = $p[1] }
}
# Only a restore point with the same number AND the same time is the one the how-to made
function Mine {
  foreach ($x in @(Get-ComputerRestorePoint -ErrorAction SilentlyContinue)) {
    $n = [string]$x.SequenceNumber
    if ($want.ContainsKey($n) -and $want[$n] -eq [string]$x.CreationTime) { $x }
  }
}
$mine = @(Mine)
if (-not $mine) { exit 1 }
if ($env:RP_MODE -ne 'apply') {
  foreach ($x in $mine) { '     {0}   {1}' -f $x.ConvertToDateTime($x.CreationTime).ToString('yyyy-MM-dd HH:mm'), $x.Description }
  exit 0
}
# Windows has one function for removing a single restore point by its number
Add-Type -Namespace JFix -Name RestorePoint -MemberDefinition '[DllImport("srclient.dll")] public static extern int SRRemoveRestorePoint(int number);'
foreach ($x in $mine) {
  $rc = [JFix.RestorePoint]::SRRemoveRestorePoint([int]$x.SequenceNumber)
  '     removing "{0}": {1}' -f $x.Description, $(if ($rc -eq 0) { 'done' } else { "Windows answered error $rc" })
}
Start-Sleep 2
if (@(Mine)) { exit 1 }
exit 0
