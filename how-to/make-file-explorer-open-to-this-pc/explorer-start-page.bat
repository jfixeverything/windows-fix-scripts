@echo off
setlocal
title Explorer start page
rem ------------------------------------------------------------------
rem  Chooses what File Explorer shows when you open it:
rem  This PC (your drives and main folders) or Quick access (recent
rem  files and folders, the Windows default).
rem  It changes one value in your own user settings. No administrator
rem  rights needed.
rem  Usage: double-click.   /auto = no questions, choose This PC.
rem ------------------------------------------------------------------
set "AUTO=0"
set "PICK=1"
if /i "%~1"=="/auto" set "AUTO=1"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  What should File Explorer open with?
echo.
echo    1 = This PC       (drives and main folders)
echo    2 = Quick access  (recent files, how Windows ships)
echo.
if "%AUTO%"=="0" choice /c 12 /n /m "  Press 1 or 2: "
if "%AUTO%"=="0" set "PICK=%errorlevel%"

rem --- Save the old value first, so undo.bat can put it back ---
if exist "%~dp0explorer-start-before.txt" goto beforesaved
reg query "%KEY%" /v LaunchTo > "%~dp0explorer-start-before.txt" 2>nul
if errorlevel 1 echo LaunchTo NOTSET> "%~dp0explorer-start-before.txt"
:beforesaved
rem --- LaunchTo: 1 = This PC, 2 = Quick access ---
reg add "%KEY%" /v LaunchTo /t REG_DWORD /d %PICK% /f >nul

set "RESULT=FAIL"
reg query "%KEY%" /v LaunchTo | find "0x%PICK%" >nul && set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" if "%PICK%"=="1" echo  PASS: File Explorer now opens with This PC.
if "%RESULT%"=="PASS" if "%PICK%"=="2" echo  PASS: File Explorer now opens with Quick access.
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be changed.
echo  It counts for the next File Explorer window you open. Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
