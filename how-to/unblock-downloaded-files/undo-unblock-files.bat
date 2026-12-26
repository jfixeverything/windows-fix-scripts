@echo off
setlocal
title Undo: Unblock files
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the "this file came from the internet" mark back on the
rem  files that "Unblock files" removed it from, so Windows warns
rem  about them again. The files themselves are not changed. It reads
rem  the list from unblock-before.txt, which that file saved next to
rem  itself. If the list is not there, it changes nothing.
rem  Files that were moved, renamed or deleted since then are skipped.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "UNDO_BEFORE=%~dp0unblock-before.txt"

if exist "%UNDO_BEFORE%" goto havebefore
echo.
echo  NOTHING TO UNDO: unblock-before.txt was not found next to this file.
echo  "Unblock files" was not run from this folder, or it was already undone.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebefore

echo.
echo  Undo for: Unblock downloaded files
echo.
echo  This script will:
echo    1. Read the list of unblocked files from unblock-before.txt
echo    2. Put the "came from the internet" mark back on each of them
echo.
echo  After this, Windows shows its security warning for these files again.
echo.
if "%AUTO%"=="0" pause
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" goto pass
if "%RC%"=="3" goto nothing
echo  FAIL: some files could not be marked again. See the lines above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

:pass
rem --- Used up: the next run of "Unblock files" starts a fresh list ---
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  PASS: the files are marked as "came from the internet" again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:nothing
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  NOTHING TO UNDO: none of the files on the list is still in its place.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$done = 0; $gone = 0; $bad = 0
foreach ($line in Get-Content -LiteralPath $env:UNDO_BEFORE -Encoding UTF8) {
  # Each line is: the file, then a tab, then the lines of its old mark with tabs between them
  $p = $line -split "`t"
  if ($p.Count -lt 2 -or -not $p[0]) { continue }
  $f = $p[0]
  if (-not (Test-Path -LiteralPath $f -PathType Leaf)) { $gone++; continue }
  try { Set-Content -LiteralPath $f -Stream Zone.Identifier -Value $p[1..($p.Count - 1)] -Force -ErrorAction Stop } catch {}
  if (Get-Item -LiteralPath $f -Stream Zone.Identifier -ErrorAction SilentlyContinue) { $done++ } else { $bad++; "  Could not mark: $f" }
}
"  Marked again: $done"
if ($gone) { "  Skipped, because the file is no longer there: $gone" }
if ($bad) { exit 1 }
if (-not $done) { exit 3 }
exit 0
