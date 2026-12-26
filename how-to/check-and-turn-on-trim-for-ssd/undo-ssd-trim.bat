@echo off
setlocal
title Undo: SSD TRIM check
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches TRIM off again, but only if it was off before the TRIM
rem  file switched it on. It knows that from trim-before.txt, which
rem  that file saves next to itself when it changes the setting.
rem  If that note is not there, TRIM was already on (or the file was
rem  not run from this folder) and nothing is changed.
rem  It changes one setting only:  fsutil behavior set
rem  DisableDeleteNotify NTFS 1   (1 means TRIM is off).
rem  No data on any drive is touched. With TRIM off an SSD slowly gets
rem  slower at writing, so only undo this if you have a reason.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BEFORE=%~dp0trim-before.txt"

if exist "%BEFORE%" goto havefile
echo.
echo  NOTHING TO UNDO: trim-before.txt is not next to this file.
echo  TRIM was already on before, the TRIM file was not run from this
echo  folder, or it was already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
find "NTFS DisableDeleteNotify 1" "%BEFORE%" >nul 2>&1
if not errorlevel 1 goto valueok
echo.
echo  FAIL: trim-before.txt cannot be read. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 1
:valueok

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo: SSD TRIM
echo.
echo  TRIM was off before the TRIM file switched it on.
echo  This script will switch TRIM off again (the setting from before).
echo  No data is touched. With TRIM off an SSD slowly gets slower at writing.
echo  Close this window now if you want to keep TRIM on.
echo.
if "%AUTO%"=="0" pause

fsutil behavior set DisableDeleteNotify NTFS 1 >nul

set "RC=1"
fsutil behavior query DisableDeleteNotify | find "NTFS DisableDeleteNotify = 1" >nul && set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: TRIM is off again, as it was before.
if "%RC%"=="1" echo  FAIL: TRIM could not be switched off.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RC%"=="0" move /y "%BEFORE%" "%BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
