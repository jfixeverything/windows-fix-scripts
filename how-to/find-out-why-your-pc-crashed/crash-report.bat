@echo off
setlocal
title Crash report
rem ------------------------------------------------------------------
rem  Lists what crashed on this PC in the last 30 days, newest first:
rem    - programs that crashed or stopped responding
rem    - blue screens
rem    - times the PC went off without a proper shutdown
rem  It reads this from the Windows event log, the same source that
rem  Reliability Monitor uses. The same text is saved on the desktop
rem  as crash-report.txt.
rem  It only reads. Nothing on the PC is changed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  What crashed on this PC in the last 30 days
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as crash-report.txt.
if not "%RC%"=="0" echo  FAIL: the report could not be made.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$since = (Get-Date).AddDays(-30)
function Read-Log($log, $provider, $ids) {
  Get-WinEvent -FilterHashtable @{ LogName = $log; ProviderName = $provider; Id = $ids; StartTime = $since } -MaxEvents 15 -ErrorAction SilentlyContinue
}
$rows = @()
foreach ($e in Read-Log 'Application' 'Application Error' 1000) {
  $rows += [pscustomobject]@{ When = $e.TimeCreated; What = "Program crashed:  $($e.Properties[0].Value)   (faulting part: $($e.Properties[3].Value), code 0x$($e.Properties[6].Value))" } }
foreach ($e in Read-Log 'Application' 'Application Hang' 1002) {
  $rows += [pscustomobject]@{ When = $e.TimeCreated; What = "Program stopped responding:  $($e.Properties[0].Value)" } }
foreach ($e in Read-Log 'System' 'Microsoft-Windows-WER-SystemErrorReporting' 1001) {
  $rows += [pscustomobject]@{ When = $e.TimeCreated; What = "BLUE SCREEN, stop code $(($e.Properties[0].Value -split ' ')[0])" } }
foreach ($e in Read-Log 'System' 'Microsoft-Windows-Kernel-Power' 41) {
  $rows += [pscustomobject]@{ When = $e.TimeCreated; What = 'PC went off without a proper shutdown (power loss, freeze or held power button)' } }
$r = @("Crash report for $env:COMPUTERNAME, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", '')
if ($rows) { $r += $rows | Sort-Object When -Descending | Select-Object -First 20 | ForEach-Object { '  {0:yyyy-MM-dd HH:mm}   {1}' -f $_.When, $_.What } }
else { $r += '  Nothing crashed in the last 30 days.' }
$r += ''
$r += "  Total: $(@($rows).Count)"
$r
try { $r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\crash-report.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
