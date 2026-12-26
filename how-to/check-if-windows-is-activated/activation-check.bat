@echo off
setlocal
title Activation check
rem ------------------------------------------------------------------
rem  Tells you whether this copy of Windows is activated, and with
rem  which kind of licence: Retail, OEM (came with the PC) or Volume
rem  (company). It also says whether a key is stored in the PC's
rem  firmware, which matters before you reinstall Windows.
rem  The same text is saved on the desktop as activation.txt.
rem  It only reads. It does not activate anything, and it never shows
rem  your full product key: only the last five characters.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Checking Windows activation...
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as activation.txt.
if not "%RC%"=="0" echo  FAIL: the licence information could not be read.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$os = Get-CimInstance Win32_OperatingSystem
$lic = Get-CimInstance SoftwareLicensingProduct -Filter "ApplicationID='55c92734-d682-4d71-983e-d6ec3f16059f' AND PartialProductKey IS NOT NULL" -ErrorAction SilentlyContinue | Select-Object -First 1
$fw = (Get-CimInstance SoftwareLicensingService -ErrorAction SilentlyContinue).OA3xOriginalProductKey
$r = @("Windows activation on $env:COMPUTERNAME, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", '')
$r += "  Edition:          $($os.Caption) (build $($os.BuildNumber))"
if ($lic) {
  $status = switch ([int]$lic.LicenseStatus) { 1 { 'ACTIVATED' } 0 { 'NOT ACTIVATED (unlicensed)' } 5 { 'NOT ACTIVATED (notification mode)' } default { 'NOT ACTIVATED (grace period)' } }
  $kind = if ($lic.Description -match 'RETAIL') { 'Retail: bought separately, can move to another PC' }
          elseif ($lic.Description -match 'OEM') { 'OEM: came with this PC, stays with this PC' }
          elseif ($lic.Description -match 'VOLUME') { 'Volume: a company or school licence' }
          else { $lic.Description }
  $r += "  Status:           $status"
  $r += "  Licence type:     $kind"
  $r += "  Product key ends: $($lic.PartialProductKey)"
  if ($lic.LicenseStatus -ne 1 -and $lic.GracePeriodRemaining -gt 0) { $r += "  Grace period:     $([int]($lic.GracePeriodRemaining / 1440)) days left" }
} else {
  $r += '  Status:           NOT ACTIVATED (no product key installed)'
}
$r += "  Key in firmware:  $(if ($fw) { 'yes, a reinstall of the same edition activates by itself' } else { 'no' })"
$r
try { $r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\activation.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
