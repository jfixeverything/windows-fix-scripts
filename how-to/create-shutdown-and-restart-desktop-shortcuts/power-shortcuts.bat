@echo off
setlocal
title Power shortcuts
rem ------------------------------------------------------------------
rem  Puts four shortcuts on your desktop: Shut down, Restart, Lock and
rem  Sign out, each with a fitting icon.
rem  It only creates four shortcut files. No administrator rights
rem  needed. To undo it, delete the shortcuts.
rem  Usage: double-click.   /auto = do not wait for a key.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Power shortcuts for the desktop
echo.
echo  This script will create four shortcuts on your desktop:
echo    Shut down    shutdown /s /t 0
echo    Restart      shutdown /r /t 0
echo    Lock         rundll32 user32.dll,LockWorkStation
echo    Sign out     shutdown /l
echo.
if "%AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file create the shortcuts ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the four shortcuts are on your desktop.
if not "%RC%"=="0" echo  FAIL: not all shortcuts could be created.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$desk = [Environment]::GetFolderPath('Desktop')
$sys  = "$env:windir\System32"
$list = @(
  @('Shut down', "$sys\shutdown.exe", '/s /t 0', 27),
  @('Restart',   "$sys\shutdown.exe", '/r /t 0', 238),
  @('Lock',      "$sys\rundll32.exe", 'user32.dll,LockWorkStation', 47),
  @('Sign out',  "$sys\shutdown.exe", '/l', 44)
)
$shell = New-Object -ComObject WScript.Shell
$made = 0
foreach ($s in $list) {
  $l = $shell.CreateShortcut("$desk\$($s[0]).lnk")
  $l.TargetPath = $s[1]; $l.Arguments = $s[2]; $l.IconLocation = "$sys\shell32.dll,$($s[3])"
  $l.Save()
  if (Test-Path "$desk\$($s[0]).lnk") { $made++; "   created: $($s[0])" }
}
if ($made -eq 4) { exit 0 } else { exit 1 }
