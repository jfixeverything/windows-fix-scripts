@echo off
setlocal
title PC uptime
rem ------------------------------------------------------------------
rem  Shows when Windows was last started, how long it has been running
rem  since then, whether Fast Startup is on (then Shut down does not
rem  reset that clock), and the last starts and shutdowns from the
rem  Windows event log.
rem  It only reads. Nothing on the PC is changed.
rem  The same text is saved on the desktop as uptime.txt.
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
if "%RC%"=="0" echo  PASS: saved on the desktop as uptime.txt.
if not "%RC%"=="0" echo  FAIL: the report could not be made.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$boot = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
$up = (Get-Date) - $boot
# If the clock was corrected after the start, that sum can go wrong: then use the Windows uptime counter
if ($up.TotalSeconds -lt 0) { $up = [TimeSpan]::FromSeconds((Get-CimInstance Win32_PerfFormattedData_PerfOS_System).SystemUpTime); $boot = (Get-Date) - $up }
$r = @()
$r += "  Last start:   $($boot.ToString('dddd d MMMM yyyy, HH:mm'))"
$r += "  Running for:  $($up.Days) days, $($up.Hours) hours, $($up.Minutes) minutes"
$r += ''
$fast = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -ErrorAction SilentlyContinue).HiberbootEnabled -eq 1 -and (Test-Path "$env:SystemDrive\hiberfil.sys")
if ($fast) { $r += '  Fast Startup: ON. "Shut down" does not reset this clock; only "Restart" does.' }
else { $r += '  Fast Startup: off. Every shut down and every restart resets this clock.' }
if ($up.Days -ge 7) { $r += ''; $r += '  That is a long time. If the PC feels slow or odd, use Restart.' }
$r += ''
$r += '  Last starts and shutdowns:'
$ev = Get-WinEvent -FilterHashtable @{ LogName = 'System'; Id = 6005, 6006, 6008, 1074 } -MaxEvents 8 -ErrorAction SilentlyContinue
foreach ($e in $ev) {
  $what = switch ($e.Id) {
    6005 { 'Windows started' }
    6006 { 'Windows shut down cleanly' }
    6008 { 'The shutdown before this start was UNEXPECTED (power loss or crash)' }
    1074 { $who = Split-Path -Leaf (($e.Properties[0].Value -split ' \(')[0]); $e.Properties[4].Value + ' asked for by ' + $who }
  }
  $r += '     {0}   {1}' -f $e.TimeCreated.ToString('yyyy-MM-dd HH:mm'), $what
}
if (-not $ev) { $r += '     (the event log has no entries)' }
$r
try { $r | Set-Content "$env:USERPROFILE\Desktop\uptime.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
