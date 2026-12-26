@echo off
setlocal
title Undo: Change DNS
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the DNS servers of your internet connection back to what
rem  they were before "Change DNS" was run: automatic, or the servers
rem  that were typed in by hand.
rem  It reads them from change-dns-before.txt, which that file saved
rem  next to itself. If that file is not there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "UNDO_BEFORE=%~dp0change-dns-before.txt"

if exist "%UNDO_BEFORE%" goto havebefore
echo.
echo  NOTHING TO UNDO: change-dns-before.txt was not found next to this file.
echo  "Change DNS" was not run from this folder, or it was already undone.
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
echo  Undo for: Change the DNS servers of this PC
echo.
echo  This script will:
echo    1. Read change-dns-before.txt next to this file
echo    2. Put the DNS servers of each connection back to what they were
echo       before the change (automatic, or the servers typed in by hand)
echo    3. Clear the DNS cache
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
rem --- Used up: the next run of "Change DNS" saves a fresh one ---
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  PASS: the DNS servers are back as they were before the change.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:nothing
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  NOTHING TO UNDO: the connections from before the change are no
echo  longer in this PC. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$base = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\'
$done = 0; $bad = 0
foreach ($line in Get-Content -LiteralPath $env:UNDO_BEFORE) {
  # Each line is: adapter id | the DNS servers that were typed in by hand (empty = automatic)
  $guid, $old = $line -split '\|', 2
  if (-not $guid) { continue }
  $want = @(([string]$old) -split '[ ,]+' | Where-Object { $_ })
  $a = Get-NetAdapter | Where-Object InterfaceGuid -eq $guid.Trim()
  if (-not $a) { '  A connection from before the change is no longer in this PC. Skipped.'; continue }
  try {
    if ($want) { Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses $want -ErrorAction Stop }
    else { Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ResetServerAddresses -ErrorAction Stop }
  } catch { "  $($_.Exception.Message)" }
  Start-Sleep -Seconds 2
  $now = @(([string](Get-ItemProperty ($base + $a.InterfaceGuid) -ErrorAction SilentlyContinue).NameServer) -split '[ ,]+' | Where-Object { $_ })
  "  $($a.Name): DNS servers are now $(if ($now) { $now -join ', ' } else { 'automatic' })"
  if (($now -join ',') -eq ($want -join ',')) { $done++ } else { $bad++ }
}
Clear-DnsClientCache
if ($bad) { exit 1 }
if (-not $done) { exit 3 }
exit 0
