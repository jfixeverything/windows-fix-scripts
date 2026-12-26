@echo off
setlocal
title Disk health
rem ------------------------------------------------------------------
rem  Shows what Windows itself reports about the health of your disks:
rem  for every disk the model, type (SSD or HDD), size and health,
rem  and for every drive letter how full it is.
rem  The same text is saved on the desktop as disk-health.txt.
rem  It only reads. Nothing on the PC is changed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Disk health
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: every disk reports Healthy. Saved as disk-health.txt on the desktop.
if "%RC%"=="1" echo  WARNING: a disk does NOT report Healthy. Back up your files now.
if "%RC%"=="2" echo  FAIL: the disks could not be read.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$disks = @(Get-PhysicalDisk -ErrorAction SilentlyContinue | Sort-Object DeviceId)
if (-not $disks) { exit 2 }
$r = @("Disk health on $env:COMPUTERNAME, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", '')
foreach ($d in $disks) {
  $r += "  Disk $($d.DeviceId): $($d.FriendlyName)"
  $r += "     Type:    $($d.MediaType)   ($($d.BusType))"
  $r += "     Size:    $([math]::Round($d.Size / 1GB)) GB"
  $r += "     Health:  $($d.HealthStatus)   ($($d.OperationalStatus))"
  $r += ''
}
foreach ($v in Get-Volume | Where-Object { $_.DriveLetter -and $_.DriveType -eq 'Fixed' } | Sort-Object DriveLetter) {
  $used = if ($v.Size) { [math]::Round(100 * ($v.Size - $v.SizeRemaining) / $v.Size) } else { 0 }
  $r += "  Drive $($v.DriveLetter):  $used% full, $([math]::Round($v.SizeRemaining / 1GB, 1)) GB free of $([math]::Round($v.Size / 1GB, 1)) GB   file system: $($v.HealthStatus)"
}
$r
$r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\disk-health.txt" -Encoding UTF8
if ($disks | Where-Object { $_.HealthStatus -ne 'Healthy' }) { exit 1 } else { exit 0 }
