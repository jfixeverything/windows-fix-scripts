@echo off
setlocal
title Change DNS
rem ------------------------------------------------------------------
rem  Changes the DNS servers of your internet connection: the servers
rem  that translate names like microsoft.com into addresses.
rem  You choose Cloudflare, Google or Quad9, or go back to automatic
rem  (the servers your router or provider hands out).
rem  It changes the IPv4 setting of every connection that is in use,
rem  empties the DNS cache, and tests that names still work.
rem  Do not use it on a work PC or with a VPN: those may need their
rem  own DNS servers.
rem  Usage: double-click.
rem  /auto = no questions: chooses Cloudflare.
rem          Only meant for testing this file.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "DNS_PICK=1"
echo.
echo  Change the DNS servers of this PC
echo.
echo    1 = Cloudflare   1.1.1.1  and  1.0.0.1
echo    2 = Google       8.8.8.8  and  8.8.4.4
echo    3 = Quad9        9.9.9.9  and  149.112.112.112  (blocks known bad sites)
echo    4 = Automatic    (back to what your router gives)
echo.
if "%AUTO%"=="0" choice /c 1234 /n /m "  Press 1, 2, 3 or 4: "
if "%AUTO%"=="0" set "DNS_PICK=%errorlevel%"
rem --- For undo.bat: the DNS servers from before the change are saved in this file ---
set "DNS_BEFORE=%~dp0change-dns-before.txt"
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the DNS servers are set and names are translated.
if not "%RC%"=="0" echo  FAIL: see the lines above. Run this file again and press 4 to go back to automatic.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$sets = @{ 1 = '1.1.1.1', '1.0.0.1'; 2 = '8.8.8.8', '8.8.4.4'; 3 = '9.9.9.9', '149.112.112.112' }
$pick = [int]$env:DNS_PICK
$nets = @(Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' })
if (-not $nets) { ''; '  No connection with a gateway was found. Nothing was changed.'; exit 1 }
# For undo.bat: save the DNS servers that were typed in by hand, per connection (first run only; empty = automatic)
if (-not (Test-Path -LiteralPath $env:DNS_BEFORE)) { $nets | ForEach-Object { $_.NetAdapter.InterfaceGuid + '|' + (Get-ItemProperty ('HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\' + $_.NetAdapter.InterfaceGuid) -ErrorAction SilentlyContinue).NameServer } | Set-Content -LiteralPath $env:DNS_BEFORE -Encoding ASCII -ErrorAction SilentlyContinue }
$ok = $true
foreach ($n in $nets) {
  $was = (Get-DnsClientServerAddress -InterfaceIndex $n.InterfaceIndex -AddressFamily IPv4).ServerAddresses -join ', '
  try {
    if ($pick -eq 4) { Set-DnsClientServerAddress -InterfaceIndex $n.InterfaceIndex -ResetServerAddresses -ErrorAction Stop }
    else { Set-DnsClientServerAddress -InterfaceIndex $n.InterfaceIndex -ServerAddresses $sets[$pick] -ErrorAction Stop }
  } catch { $ok = $false; "  $($_.Exception.Message)" }
  Start-Sleep -Seconds 2
  $now = (Get-DnsClientServerAddress -InterfaceIndex $n.InterfaceIndex -AddressFamily IPv4).ServerAddresses
  ''
  "  Connection: $($n.InterfaceAlias)"
  "     before:  $was"
  "     now:     $($now -join ', ')"
  if ($pick -ne 4 -and $now[0] -ne $sets[$pick][0]) { $ok = $false }
}
Clear-DnsClientCache
''
try { $a = (Resolve-DnsName www.microsoft.com -Type A -DnsOnly -ErrorAction Stop | Where-Object IPAddress | Select-Object -First 1).IPAddress; "  Test: www.microsoft.com is found ($a)" }
catch { $ok = $false; '  Test: www.microsoft.com could NOT be found with these servers.' }
if ($ok) { exit 0 } else { exit 1 }
