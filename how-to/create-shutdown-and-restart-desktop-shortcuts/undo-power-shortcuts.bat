@echo off
setlocal
title Undo: Power shortcuts
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Removes the four desktop shortcuts that the power shortcuts file
rem  created: Shut down, Restart, Lock and Sign out.
rem  A shortcut with one of these names that does something else was
rem  not made by that file and is left alone.
rem  Nothing else is touched. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: Power shortcuts for the desktop
echo.
echo  This script will remove these four shortcuts from your desktop,
echo  if they are the ones the power shortcuts file created:
echo    Shut down, Restart, Lock, Sign out
echo  Nothing else is touched.
echo.
if "%AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file remove the shortcuts ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the shortcuts are removed from your desktop.
if "%RC%"=="2" echo  NOTHING TO UNDO: none of the four shortcuts is on your desktop.
if not "%RC%"=="0" if not "%RC%"=="2" echo  FAIL: a shortcut could not be removed. Delete it by hand: right-click it, Delete.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RC%"=="0" exit /b 0
if "%RC%"=="2" exit /b 0
exit /b 1

#POWERSHELL-PART#
$desk = [Environment]::GetFolderPath('Desktop')
$sys  = "$env:windir\System32"
$list = @(
  @('Shut down', "$sys\shutdown.exe", '/s /t 0'),
  @('Restart',   "$sys\shutdown.exe", '/r /t 0'),
  @('Lock',      "$sys\rundll32.exe", 'user32.dll,LockWorkStation'),
  @('Sign out',  "$sys\shutdown.exe", '/l')
)
$shell = New-Object -ComObject WScript.Shell
$removed = 0; $left = 0
foreach ($s in $list) {
  $p = "$desk\$($s[0]).lnk"
  if (-not (Test-Path -LiteralPath $p)) { "   not on the desktop: $($s[0])"; continue }
  # only remove it if it is the shortcut that the power shortcuts file makes
  $l = $shell.CreateShortcut($p)
  if ($l.TargetPath -ne $s[1] -or $l.Arguments -ne $s[2]) { "   left alone, it does something else: $($s[0])"; continue }
  Remove-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue
  if (Test-Path -LiteralPath $p) { $left++; "   could not remove: $($s[0])" } else { $removed++; "   removed: $($s[0])" }
}
if ($left -gt 0) { exit 1 }
if ($removed -eq 0) { exit 2 }
exit 0
