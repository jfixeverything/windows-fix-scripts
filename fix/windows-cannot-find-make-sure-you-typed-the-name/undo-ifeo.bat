@echo off
setlocal
title Undo: Windows cannot find a program that is there
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the Debugger entries that fix.bat removed from
rem  "Image File Execution Options". It reads them from ifeo-before.txt,
rem  which fix.bat saved next to itself. Nothing else is changed.
rem  Those entries are what stopped the named programs from starting,
rem  so after this undo the "Windows cannot find" message comes back.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0undo-ifeo-log.txt"
set "BEFORE=%~dp0ifeo-before.txt"

rem --- Without the saved file there is nothing to put back ---
if not exist "%BEFORE%" goto nothing

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: the fix for "Windows cannot find ..." for a program that exists
echo.
echo  Debugger entries that the fix removed (program = debugger):
for /f "usebackq tokens=1* delims=|" %%a in ("%BEFORE%") do echo    %%a  =  %%b
echo.
echo  This script will:
echo    1. Put each of these Debugger entries back, exactly as it was
echo    2. Leave an entry alone if the program has a different Debugger entry now
echo.
echo  After this, Windows refuses to start these programs again, the same
echo  as before the fix.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started > "%LOG%"

powershell -NoProfile -Command "$base='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'; $fail=0; foreach ($l in Get-Content -LiteralPath '%BEFORE%') { $i=$l.IndexOf('|'); if ($i -gt 0) { $n=$l.Substring(0,$i); $d=$l.Substring($i+1); $p=Join-Path $base $n; if (-not (Test-Path -LiteralPath $p)) { New-Item -Path $p -Force | Out-Null }; $now=(Get-ItemProperty -LiteralPath $p -Name Debugger -ErrorAction SilentlyContinue).Debugger; if ($now -and ($now -ne $d)) { Write-Output ('   Left alone  ' + $n + '   (it has a different Debugger entry now)') } else { Set-ItemProperty -LiteralPath $p -Name Debugger -Value $d -Type String; Write-Output ('   Put back    ' + $n + '  ->  ' + $d) }; if (-not (Get-ItemProperty -LiteralPath $p -Name Debugger -ErrorAction SilentlyContinue).Debugger) { $fail++ } } }; if ($fail -gt 0) { exit 1 } else { exit 0 }" > "%TEMP%\undo-ifeo-out.txt" 2>&1
set "RC=%errorlevel%"
type "%TEMP%\undo-ifeo-out.txt"
type "%TEMP%\undo-ifeo-out.txt" >> "%LOG%"
del "%TEMP%\undo-ifeo-out.txt" >nul 2>&1

set "RESULT=FAIL"
if "%RC%"=="0" set "RESULT=PASS"
rem --- The saved file is used up now. A later run of fix.bat saves a new one. ---
if "%RESULT%"=="PASS" del "%BEFORE%" >nul 2>&1
echo.
if "%RESULT%"=="PASS" echo  PASS: the Debugger entries are back, as they were before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: an entry could not be put back. See undo-ifeo-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: ifeo-before.txt is not next to this file. The fix was
echo  not run from this folder, it removed nothing, or it was already undone.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
