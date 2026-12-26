@echo off
setlocal
title Windows version
rem ------------------------------------------------------------------
rem  Shows which Windows this PC has: edition, version, build number,
rem  32 or 64 bit, the date it was installed, and whether it is
rem  activated and with which kind of licence.
rem  It only reads. Nothing on the PC is changed.
rem  It never shows the full product key, only its last five characters.
rem  The same text is saved on the desktop as windows-version.txt.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as windows-version.txt.
if not "%RC%"=="0" echo  FAIL: the report could not be made.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$cv = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
$os = Get-CimInstance Win32_OperatingSystem
$ver = $cv.DisplayVersion; if (-not $ver) { $ver = $cv.ReleaseId }
$r = @()
$r += "  Windows on this PC ($env:COMPUTERNAME), checked $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
$r += ''
$r += "  Edition:       $($os.Caption)"
$r += "  Version:       $ver"
$r += "  Build:         $($cv.CurrentBuild).$($cv.UBR)"
$r += "  Type:          $($os.OSArchitecture)"
$r += "  Installed on:  $($os.InstallDate.ToString('yyyy-MM-dd'))"
$r += ''
# The Windows licence (not Office): the entry that has a product key
$lic = Get-CimInstance SoftwareLicensingProduct -Filter "ApplicationID='55c92734-d682-4d71-983e-d6ec3f16059f' AND PartialProductKey IS NOT NULL" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($lic) {
  $state = @{ 0 = 'NOT activated'; 1 = 'Activated'; 2 = 'Not activated yet (grace period)'; 3 = 'Not activated (grace period after a hardware change)'; 4 = 'Not genuine (grace period)'; 5 = 'NOT activated (Windows shows reminders)'; 6 = 'Extended grace period' }[[int]$lic.LicenseStatus]
  $kind = 'Other'
  if ($lic.Description -match 'RETAIL') { $kind = 'Retail: bought separately, can usually move to another PC' }
  elseif ($lic.Description -match 'OEM') { $kind = 'OEM: came with this PC and stays with it' }
  elseif ($lic.Description -match 'EVAL') { $kind = 'Evaluation: a time-limited trial' }
  elseif ($lic.Description -match 'VOLUME') { $kind = 'Volume: a licence from an organisation' }
  $r += "  Activation:    $state"
  $r += "  Licence type:  $kind"
  if ($lic.GracePeriodRemaining -gt 0) { $r += "  Runs out in:   $([math]::Floor($lic.GracePeriodRemaining / 1440)) days" }
  $r += "  Product key:   ends in $($lic.PartialProductKey)"
} else {
  $r += '  Activation:    NOT activated (no product key is installed)'
}
$r
try { $r | Set-Content "$env:USERPROFILE\Desktop\windows-version.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
