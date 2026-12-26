@echo off
setlocal
title Fix: DNS server not responding
rem ------------------------------------------------------------------
rem  Sets every connected network adapter back to "Obtain DNS server
rem  address automatically", clears the DNS cache, and tests a lookup.
rem  Your old DNS settings are written to a log next to this file.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-dns-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "DNS server isn't responding" / DNS_PROBE_FINISHED_BAD_CONFIG
echo.
echo  Your current DNS servers:
netsh interface ipv4 show dnsservers | findstr /i /c:"Configuration" /c:"DNS"
echo.
echo  This script will:
echo    1. Write these settings to fix-dns-log.txt next to this file
echo    2. Set every connected adapter to get its DNS server automatically
echo    3. Clear the DNS cache and test that names resolve again
echo.
echo  If you chose a DNS server yourself (for example 1.1.1.1 or 8.8.8.8),
echo  this removes that choice. You can type it in again afterwards.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
netsh interface ipv4 show dnsservers >> "%LOG%" 2>&1

rem --- For undo.bat: save the DNS servers that were typed in by hand, per adapter (first run only) ---
if not exist "%~dp0dns-before.txt" powershell -NoProfile -Command "Get-NetAdapter | Where-Object Status -eq 'Up' | ForEach-Object { $_.InterfaceGuid + '|' + (Get-ItemProperty ('HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\' + $_.InterfaceGuid) -ErrorAction SilentlyContinue).NameServer }" > "%~dp0dns-before.txt" 2>nul
for /f "skip=3 tokens=1,2,3*" %%a in ('netsh interface show interface') do (
  if /i "%%b"=="Connected" (
    echo  Setting "%%d" to automatic DNS...
    netsh interface ipv4 set dnsservers name="%%d" source=dhcp >> "%LOG%" 2>&1
  )
)
ipconfig /flushdns >> "%LOG%" 2>&1
timeout /t 4 /nobreak >nul

set "RESULT=FAIL"
powershell -NoProfile -Command "try { Resolve-DnsName example.com -Type A -DnsOnly -ErrorAction Stop | Out-Null; exit 0 } catch { exit 1 }"
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: names resolve again. Reload the page in your browser.
if "%RESULT%"=="FAIL" echo  FAIL: names still do not resolve. Restart your router, then see fix-dns-log.txt.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
