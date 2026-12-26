@echo off
setlocal
title Undo: DNS server not responding
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the DNS servers that were typed in by hand before the
rem  fix set your network adapters to "automatic".
rem  It reads them from dns-before.txt, which the fix saved next to
rem  itself. If that file is not there, it changes nothing.
rem  The cleared DNS cache is not put back: Windows fills it again.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "UNDO_BEFORE=%~dp0dns-before.txt"

if exist "%UNDO_BEFORE%" goto havebefore
echo.
echo  NOTHING TO UNDO: dns-before.txt was not found next to this file.
echo  The fix was not run from this folder, or it was already undone.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebefore

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo for the fix: "DNS server isn't responding"
echo.
echo  This script will:
echo    1. Read dns-before.txt next to this file
echo    2. Put back the DNS servers each network adapter had before the fix
echo    3. Clear the DNS cache
echo.
echo  If those old DNS servers were the problem, websites will stop
echo  opening again. In that case, run the fix again.
echo.
if "%AUTO%"=="0" pause
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" goto pass
if "%RC%"=="3" goto nothing
echo  FAIL: the old DNS servers could not be put back. See the lines above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

:pass
rem --- Used up: the next run of the fix saves a fresh one ---
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  PASS: the DNS servers are back as they were before the fix.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:nothing
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  NOTHING TO UNDO: before the fix no adapter that is still in this PC had
echo  a DNS server typed in by hand, so there is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$base = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\'
$done = 0; $bad = 0
foreach ($line in Get-Content -LiteralPath $env:UNDO_BEFORE) {
  # Each line is: adapter id | the DNS servers that were typed in by hand (empty = automatic)
  $guid, $old = $line -split '\|', 2
  $want = @(([string]$old) -split '[ ,]+' | Where-Object { $_ })
  if (-not $guid -or -not $want) { continue }
  $a = Get-NetAdapter | Where-Object InterfaceGuid -eq $guid.Trim()
  if (-not $a) { '  An adapter from before the fix is no longer in this PC. Skipped.'; continue }
  try { Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses $want -ErrorAction Stop } catch { "  $($_.Exception.Message)" }
  Start-Sleep -Seconds 2
  $now = @(([string](Get-ItemProperty ($base + $a.InterfaceGuid) -ErrorAction SilentlyContinue).NameServer) -split '[ ,]+' | Where-Object { $_ })
  "  $($a.Name): DNS servers are now $($now -join ', ')"
  if (($now -join ',') -eq ($want -join ',')) { $done++ } else { $bad++ }
}
Clear-DnsClientCache
if ($bad) { exit 1 }
if (-not $done) { exit 3 }
exit 0
