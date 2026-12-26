@echo off
setlocal
title Undo: Startup programs
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the on/off mark of every startup program back to what it was
rem  before the how-to file was first used from this folder.
rem  It reads the old marks from startup-before.txt, which the how-to
rem  saved next to itself. If that file is not here, it changes nothing.
rem  Programs that were not in the list at that time are left alone.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "SP_BEFORE=%~dp0startup-before.txt"

echo.
echo  Undo: Startup programs
echo.

rem --- Without the saved marks from the how-to there is nothing to put back ---
if exist "%SP_BEFORE%" goto havefile
echo  NOTHING TO UNDO: startup-before.txt was not found next to this file.
echo  The how-to was not run from this folder, or its changes were undone already.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile

echo  This script will put these startup programs back to on or OFF,
echo  the way they were before the how-to:
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
set "SP_MODE=show"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[-1]"
if errorlevel 1 goto badfile
echo.
echo  Nothing is deleted or uninstalled. Other programs are left alone.
echo.
if "%AUTO%"=="0" pause

set "SP_MODE=apply"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[-1]"
if errorlevel 1 goto fail
rem --- The saved marks have been used; remove them so a later run of the how-to saves fresh ones ---
del /f /q "%SP_BEFORE%" >nul 2>&1
echo.
echo  PASS: the startup programs are set as they were before the how-to.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:badfile
echo.
echo  FAIL: startup-before.txt could not be read. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 1

:fail
echo.
echo  FAIL: a mark could not be put back. Run this file again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

#POWERSHELL-PART#
$ap = 'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved'
# Each saved line is: old mark | Run or StartupFolder | name of the startup program
$rows = @()
foreach ($line in Get-Content -LiteralPath $env:SP_BEFORE -Encoding UTF8) {
  $p = $line -split '\|', 3
  if ($p.Count -eq 3 -and ('Run', 'StartupFolder' -contains $p[1]) -and $p[0] -match '^(ABSENT|([0-9A-F]{2})+)$') { $rows += [pscustomobject]@{ Old = $p[0]; Sub = $p[1]; Name = $p[2] } }
}
if (-not $rows) { exit 1 }
# A mark whose first byte is odd means "switched off"; no mark at all means "on"
function Word($hex) { if ($hex -ne 'ABSENT' -and ([Convert]::ToByte($hex.Substring(0, 2), 16) -band 1)) { 'OFF' } else { 'on ' } }
if ($env:SP_MODE -ne 'apply') { foreach ($r in $rows) { "   [$(Word $r.Old)]  $($r.Name)" }; exit 0 }
$bad = 0
foreach ($r in $rows) {
  $path = "$ap\$($r.Sub)"
  $k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($path, $true)
  if (-not $k) {
    if ($r.Old -eq 'ABSENT') { "   [$(Word $r.Old)]  $($r.Name)   is like that already"; continue }
    $k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($path)
  }
  if ($r.Old -eq 'ABSENT') { $k.DeleteValue($r.Name, $false) }
  else { $k.SetValue($r.Name, [byte[]]@($r.Old -split '(..)' -ne '' | ForEach-Object { [Convert]::ToByte($_, 16) }), [Microsoft.Win32.RegistryValueKind]::Binary) }
  $now = $k.GetValue($r.Name)
  $nowHex = if ($null -eq $now) { 'ABSENT' } else { ($now | ForEach-Object { $_.ToString('X2') }) -join '' }
  $k.Close()
  if ($nowHex -eq $r.Old) { "   [$(Word $r.Old)]  $($r.Name)   put back" } else { $bad++; "   $($r.Name)   could NOT be put back" }
}
if ($bad) { exit 1 }
exit 0
