@echo off
setlocal
title Auto lock
rem ------------------------------------------------------------------
rem  Makes the PC lock itself when nobody has touched it for a few
rem  minutes: the screen goes black, and Windows asks for your password
rem  when you come back. Or switches that off again.
rem  It sets the Blank screen saver with "On resume, display logon
rem  screen" for your own user account. No administrator rights needed.
rem  This protects only if your account has a password or PIN.
rem  Usage: double-click.   /auto = no questions, chooses 5 minutes.
rem ------------------------------------------------------------------
set "AUTO=0"
set "LOCK_PICK=2"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Lock this PC automatically when you walk away
echo.
echo    1 = after  2 minutes
echo    2 = after  5 minutes
echo    3 = after 10 minutes
echo    4 = never (switch it off)
echo.
if "%AUTO%"=="0" choice /c 1234 /n /m "  Press 1, 2, 3 or 4: "
if "%AUTO%"=="0" set "LOCK_PICK=%errorlevel%"
rem --- Save the old screen saver settings first, so undo.bat can put them back ---
if exist "%~dp0auto-lock-before.txt" goto beforesaved
reg query "HKCU\Control Panel\Desktop" > "%~dp0auto-lock-before.txt" 2>nul
:beforesaved
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the setting is active now.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$min = @{ 1 = 2; 2 = 5; 3 = 10; 4 = 0 }[[int]$env:LOCK_PICK]
$k = 'HKCU:\Control Panel\Desktop'
# Tell Windows directly, so it counts right away and not only after the next sign-in
Add-Type -Namespace Win -Name Spi -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint action, uint param, IntPtr ptr, uint flags);'
if ($min -gt 0) {
  Set-ItemProperty $k 'SCRNSAVE.EXE' "$env:SystemRoot\System32\scrnsave.scr"
  [void][Win.Spi]::SystemParametersInfo(15, [uint32]($min * 60), [IntPtr]::Zero, 3)   # waiting time in seconds
  [void][Win.Spi]::SystemParametersInfo(119, 1, [IntPtr]::Zero, 3)                    # ask for the password on resume
  [void][Win.Spi]::SystemParametersInfo(17, 1, [IntPtr]::Zero, 3)                     # screen saver on
} else {
  [void][Win.Spi]::SystemParametersInfo(119, 0, [IntPtr]::Zero, 3)
  [void][Win.Spi]::SystemParametersInfo(17, 0, [IntPtr]::Zero, 3)
  Remove-ItemProperty $k 'SCRNSAVE.EXE' -ErrorAction SilentlyContinue
}
$p = Get-ItemProperty $k
''
if ($min -gt 0) {
  "  Screen saver:        Blank, after $([int]$p.ScreenSaveTimeOut / 60) minutes without mouse or keyboard"
  "  Password on resume:  $(if ($p.ScreenSaverIsSecure -eq '1') { 'yes' } else { 'NO' })"
  if ($p.ScreenSaverIsSecure -eq '1' -and $p.ScreenSaveActive -eq '1' -and [int]$p.ScreenSaveTimeOut -eq $min * 60) { exit 0 } else { exit 1 }
} else {
  '  Automatic lock:      off'
  if ($p.ScreenSaveActive -ne '1') { exit 0 } else { exit 1 }
}
