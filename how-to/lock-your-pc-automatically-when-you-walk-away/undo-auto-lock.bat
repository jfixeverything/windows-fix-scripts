@echo off
setlocal
title Undo: Auto lock
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the screen saver settings of your own user account back to
rem  what they were before fix.bat changed them: screen saver on or off,
rem  which screen saver, the waiting time, and whether Windows asks for
rem  your password afterwards. It reads them from auto-lock-before.txt,
rem  which fix.bat saved next to itself. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BEFORE=%~dp0auto-lock-before.txt"

echo.
echo  Undo: lock this PC automatically when you walk away
echo.
rem --- Without the saved file there is nothing to put back ---
if not exist "%BEFORE%" goto nothing

echo  This script will put these settings back to how they were before the fix:
echo    1. Screen saver on or off, and which screen saver
echo    2. The waiting time
echo    3. Asking for your password when you come back
echo.
if "%AUTO%"=="0" pause
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
rem --- The saved file is used up now. A later run of fix.bat saves a new one. ---
if "%RC%"=="0" del "%BEFORE%" >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: the screen saver settings are back to how they were before the fix.
if not "%RC%"=="0" echo  FAIL: the settings could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RC%"=="0" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: auto-lock-before.txt is not next to this file. The fix
echo  was not run from this folder, or it was already undone.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$k = 'HKCU:\Control Panel\Desktop'
$names = 'ScreenSaveActive', 'ScreenSaverIsSecure', 'ScreenSaveTimeOut', 'SCRNSAVE.EXE'
# The saved file is a list of the old values, one per line:  name  REG_SZ  value
$text = @(Get-Content -LiteralPath $env:BEFORE)
if (-not ($text -match 'Control Panel\\Desktop')) { '  auto-lock-before.txt could not be read. Nothing was changed.'; exit 1 }
$old = @{}
foreach ($line in $text) {
  if ($line -match '^\s+(\S+)\s+REG_SZ\s*(.*)$') { if ($names -contains $matches[1]) { $old[$matches[1]] = $matches[2].TrimEnd() } }
}
$seconds = 0
if ("$($old['ScreenSaveTimeOut'])" -match '^\d+$') { $seconds = [uint32]"$($old['ScreenSaveTimeOut'])" }
$secure = 0; if ($old['ScreenSaverIsSecure'] -eq '1') { $secure = 1 }
$active = 0; if ($old['ScreenSaveActive'] -eq '1') { $active = 1 }
# Tell Windows directly, so it counts right away and not only after the next sign-in
Add-Type -Namespace Win -Name Spi -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint action, uint param, IntPtr ptr, uint flags);'
if ($seconds -gt 0) { [void][Win.Spi]::SystemParametersInfo(15, [uint32]$seconds, [IntPtr]::Zero, 3) }   # waiting time in seconds
[void][Win.Spi]::SystemParametersInfo(119, [uint32]$secure, [IntPtr]::Zero, 3)                            # ask for the password on resume
[void][Win.Spi]::SystemParametersInfo(17, [uint32]$active, [IntPtr]::Zero, 3)                             # screen saver on or off
# Then write the four values exactly as they were; a value that did not exist before is removed again
foreach ($n in $names) {
  if ($old.ContainsKey($n)) { Set-ItemProperty $k $n $old[$n] } else { Remove-ItemProperty $k $n -ErrorAction SilentlyContinue }
}
# Check the result
$p = Get-ItemProperty $k
$bad = 0
foreach ($n in $names) {
  $now = $p.$n
  if ($old.ContainsKey($n)) { if ("$now" -ne $old[$n]) { $bad++ } } elseif ($null -ne $now) { $bad++ }
}
''
"  Screen saver:        $(if ($p.ScreenSaveActive -eq '1' -and $p.'SCRNSAVE.EXE') { 'on' } else { 'off' })"
if ($p.ScreenSaveTimeOut) { "  Waiting time:        $([math]::Round([int]$p.ScreenSaveTimeOut / 60, 1)) minutes" }
"  Password on resume:  $(if ($p.ScreenSaverIsSecure -eq '1') { 'yes' } else { 'no' })"
if ($bad -gt 0) { exit 1 } else { exit 0 }
