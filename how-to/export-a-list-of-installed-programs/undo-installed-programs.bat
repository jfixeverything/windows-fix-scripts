@echo off
setlocal
title Undo: Installed programs
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  The how-to only read the list of installed programs; it changed
rem  and uninstalled nothing. The only things it left behind are the
rem  two lists on your desktop: installed-programs.txt and
rem  installed-programs.csv. This file deletes those two lists and
rem  nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
rem --- Ask Windows where your desktop is, the same way the how-to does ---
set "DESK=%USERPROFILE%\Desktop"
for /f "usebackq delims=" %%d in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESK=%%d"
set "T=%DESK%\installed-programs.txt"
set "C=%DESK%\installed-programs.csv"

echo.
echo  Undo: List of installed programs
echo.
echo  The how-to only read information. It changed nothing on the PC.
echo  The only things it left behind are the two lists on your desktop:
echo    "%T%"
echo    "%C%"
echo.

rem --- Only delete a list if it is there and it is the one from the how-to ---
set "DELT=0"
set "DELC=0"
if not exist "%T%" goto checkcsv
"%SystemRoot%\System32\find.exe" "Installed programs on " "%T%" >nul 2>&1
if not errorlevel 1 set "DELT=1"
if "%DELT%"=="0" echo  The installed-programs.txt on your desktop was not made by the how-to. It is left alone.
:checkcsv
if not exist "%C%" goto checked
"%SystemRoot%\System32\find.exe" "Publisher" "%C%" >nul 2>&1
if not errorlevel 1 set "DELC=1"
if "%DELC%"=="0" echo  The installed-programs.csv on your desktop was not made by the how-to. It is left alone.
:checked
if "%DELT%%DELC%"=="00" goto nofile

echo  This script will delete:
if "%DELT%"=="1" echo    installed-programs.txt
if "%DELC%"=="1" echo    installed-programs.csv
echo  Nothing else.
echo.
if "%AUTO%"=="0" pause
if "%DELT%"=="1" del /f /q "%T%" >nul 2>&1
if "%DELC%"=="1" del /f /q "%C%" >nul 2>&1
if "%DELT%"=="1" if exist "%T%" goto fail
if "%DELC%"=="1" if exist "%C%" goto fail
echo  PASS: the lists are removed from your desktop.
goto endok

:nofile
echo  NOTHING TO UNDO: there are no lists from the how-to on your desktop.
:endok
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:fail
echo  FAIL: a list could not be deleted. Close it if it is open, then run this file again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1
