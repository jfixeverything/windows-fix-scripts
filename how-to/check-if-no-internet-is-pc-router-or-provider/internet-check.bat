@echo off
setlocal
title Internet check
rem ------------------------------------------------------------------
rem  No internet? This file finds out where the connection stops:
rem  in this PC, at your router, at your provider, or at the name
rem  service (DNS). It runs five small tests and tells you the result
rem  in plain words. The result is also saved as network-check.txt
rem  next to this file.
rem  It only tests. It changes no setting and needs no administrator
rem  rights.
rem  Usage: double-click.   /auto = do not wait for a key.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0network-check.txt"

echo.
echo  Internet check
echo.
echo  Testing... this takes about 20 seconds.
echo.
rem --- The PowerShell lines at the bottom of this file do the tests ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" > "%OUT%" 2>&1
type "%OUT%"

set "RESULT=FAIL"
find "RESULT" "%OUT%" >nul 2>&1
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: all tests ran. The result is saved as network-check.txt.
if "%RESULT%"=="FAIL" echo  FAIL: the tests could not run. See the lines above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

#POWERSHELL-PART#
$ErrorActionPreference = 'SilentlyContinue'
function Line($ok, $text) { $m = if ($ok) { 'OK  ' } else { 'FAIL' }; "   [$m]  $text" }
function Ping($a) { [bool](Test-Connection $a -Count 2 -Quiet) }
$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' } | Select-Object -First 1
$ip  = if ($cfg) { $cfg.IPv4Address.IPAddress | Select-Object -First 1 }
$gw  = if ($cfg) { $cfg.IPv4DefaultGateway.NextHop | Select-Object -First 1 }
$t1 = [bool]$ip -and $ip -notlike '169.254.*'
$t2 = $t1 -and (Ping $gw)
$t3 = (Ping '1.1.1.1') -or (Ping '8.8.8.8')
$t4 = [bool](Resolve-DnsName 'www.microsoft.com' -Type A -DnsOnly)
$t5 = $false
try { $t5 = (Invoke-WebRequest 'http://www.msftconnecttest.com/connecttest.txt' -UseBasicParsing -TimeoutSec 8).Content -match 'Microsoft' } catch {}
"  Internet check, made on $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
''
Line $t1 "1. This PC has a network address        ($(if ($ip) { $ip } else { 'none' }))"
Line $t2 "2. Your router answers                  ($(if ($gw) { $gw } else { 'no router found' }))"
Line $t3 '3. The internet answers                 (1.1.1.1 or 8.8.8.8)'
Line $t4 '4. Names are translated to addresses    (DNS, www.microsoft.com)'
Line $t5 '5. A web page can be loaded             (msftconnecttest.com)'
''
$r = if (-not $t1) { 'This PC is not connected to a network. Check the cable or the Wi-Fi switch, and restart the router if other devices are offline too.' }
elseif (-not $t3 -and -not $t2) { 'This PC cannot reach your router. The problem is between the PC and the router: cable, Wi-Fi signal, or the router itself. Restart the router.' }
elseif (-not $t3) { 'Your router answers, but the internet does not. The problem is the router or your provider. Restart the router; if that does not help, call your provider.' }
elseif (-not $t4) { 'The internet works, but names are not translated (DNS). Change the DNS server on this PC or restart the router.' }
elseif (-not $t5) { 'The connection and DNS work, but web pages do not load. Look at proxy settings, security software or a firewall on this PC.' }
else { 'Your connection works. If one website or app does not, the problem is on their side or inside that app.' }
"  RESULT: $r"
if ($t3 -and -not $t2 -and $t1) { ''; '  Note: your router did not answer test 2, but the internet works. Some routers never answer this test. You can ignore it.' }
