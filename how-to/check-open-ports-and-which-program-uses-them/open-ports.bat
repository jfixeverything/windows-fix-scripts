@echo off
setlocal
title Open ports
rem ------------------------------------------------------------------
rem  Lists every port on this PC that is waiting for a connection, and
rem  the name of the program behind it. netstat only gives you a
rem  process number; this looks the name up for you.
rem  It also tells you whether a port listens for other computers or
rem  only for this PC itself.
rem  The same list is saved on the desktop as open-ports.txt.
rem  It only reads. Nothing on the PC is changed or closed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Open ports and the programs behind them
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as open-ports.txt.
if not "%RC%"=="0" echo  FAIL: the list could not be made.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$names = @{}
Get-Process | ForEach-Object { $names[[int]$_.Id] = $_.ProcessName }
$svc = @{}
Get-CimInstance Win32_Service -Filter 'ProcessId > 0' | ForEach-Object { $svc[[int]$_.ProcessId] += @($_.Name) }
$rows = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | Sort-Object LocalPort, LocalAddress | ForEach-Object {
  $id = [int]$_.OwningProcess
  $who = if ($id -eq 4) { 'System (Windows itself)' } elseif ($names[$id]) { $names[$id] } else { '?' }
  if ($names[$id] -eq 'svchost' -and $svc[$id]) { $who = 'Windows service: ' + ($svc[$id] -join ', ') }
  $reach = if ($_.LocalAddress -in '127.0.0.1', '::1') { 'this PC only' } else { 'other computers' }
  [pscustomobject]@{ Port = $_.LocalPort; Reach = $reach; Id = $id; Who = $who }
} | Sort-Object Port, Reach, Who -Unique
if (-not $rows) { exit 1 }
$r = @("Open TCP ports on $env:COMPUTERNAME, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", '', '   Port  Open for          Process  Program', '  -----  ---------------  -------  -------')
$r += $rows | ForEach-Object { '  {0,5}  {1,-15}  {2,7}  {3}' -f $_.Port, $_.Reach, $_.Id, $_.Who }
$r += ''
$r += "  Ports found: $(@($rows).Count)"
$r
try { $r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\open-ports.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
