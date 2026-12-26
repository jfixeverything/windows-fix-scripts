@echo off
setlocal
title Network devices
rem ------------------------------------------------------------------
rem  Lists every device that answers on your home network: its
rem  address, its hardware (MAC) address and, where it gives one, its
rem  name. Use it to see what is connected to your router.
rem  How: it sends one ping to each of the 254 addresses of your own
rem  network, then reads the list Windows keeps of who answered.
rem  That is all it does: it does not log in to anything, and it
rem  only looks at the network this PC is on.
rem  The list is saved on the desktop as network-devices.txt.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Looking for devices on your network (about 10 seconds)...
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as network-devices.txt.
if not "%RC%"=="0" echo  FAIL: no network connection was found.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' } | Select-Object -First 1
if (-not $cfg) { exit 1 }
$me = $cfg.IPv4Address[0].IPAddress
$gw = $cfg.IPv4DefaultGateway[0].NextHop
$net = $me.Substring(0, $me.LastIndexOf('.'))
# one ping to each address, all at the same time
$pings = 1..254 | ForEach-Object { (New-Object Net.NetworkInformation.Ping).SendPingAsync("$net.$_", 800) }
try { [Threading.Tasks.Task]::WaitAll($pings) } catch { }
$rows = Get-NetNeighbor -AddressFamily IPv4 -InterfaceIndex $cfg.InterfaceIndex |
  Where-Object { $_.IPAddress -like "$net.*" -and $_.IPAddress -notlike '*.255' -and $_.LinkLayerAddress -and $_.LinkLayerAddress -notmatch '^(00-){5}00$|^(FF-){5}FF$' -and $_.State -ne 'Unreachable' } |
  Sort-Object { [int]($_.IPAddress.Split('.')[3]) }
$r = @("Devices on the network $net.0, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", '', '  Address          Hardware address   Name', '  ---------------  -----------------  ----')
$r += '  {0,-15}  {1,-17}  {2}' -f $me, $cfg.NetAdapter.MacAddress, "$env:COMPUTERNAME (this PC)"
foreach ($n in $rows) {
  $name = ''
  $look = [Net.Dns]::GetHostEntryAsync($n.IPAddress)
  try { if ($look.Wait(1500)) { $name = $look.Result.HostName } } catch { }
  if ($n.IPAddress -eq $gw) { $name = ("$name (your router)").Trim() }
  $r += '  {0,-15}  {1,-17}  {2}' -f $n.IPAddress, $n.LinkLayerAddress, $name
}
$r += ''
$r += "  Devices found: $(@($rows).Count + 1)"
$r
try { $r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\network-devices.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
