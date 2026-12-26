@echo off
setlocal
title Undo: This operation has been cancelled due to restrictions in effect on this computer
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the NoControlPanel policy value that fix.bat removed, with
rem  the same number it had before. It reads that number from the backup
rem  files fix.bat saved next to itself (controlpanel-policy-backup.reg
rem  and controlpanel-policy-machine-backup.reg). Nothing else is changed.
rem  After this undo, Control Panel and Settings are blocked again.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
set "SID="
:args
if "%~1"=="" goto argsdone
if /i "%~1"=="/auto" set "AUTO=1"
if /i "%~1"=="/sid" set "SID=%~2"
shift /1
goto args
:argsdone

set "UBAK=%~dp0controlpanel-policy-backup.reg"
set "MBAK=%~dp0controlpanel-policy-machine-backup.reg"
set "LOG=%~dp0undo-controlpanel-log.txt"

rem --- Read the old number of the value from the backups that fix.bat saved.
rem --- Only this one value is put back, not the rest of the backup.
set "UOLD="
set "MOLD="
if exist "%UBAK%" for /f "tokens=2 delims=:" %%v in ('type "%UBAK%" ^| find /i "NoControlPanel" ^| find /i "=dword:"') do set "UOLD=%%v"
if exist "%MBAK%" for /f "tokens=2 delims=:" %%v in ('type "%MBAK%" ^| find /i "NoControlPanel" ^| find /i "=dword:"') do set "MOLD=%%v"
if not defined UOLD if not defined MOLD goto nothing

rem --- Remember WHO started this file, the same way fix.bat does, so that
rem --- "current user" points at the right person after the admin prompt.
if not defined SID for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "SID=%%~i"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID% /auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID%' -Verb RunAs"
exit /b
:isadmin

set "UKEY=HKU\%SID%\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer"
set "MKEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"

echo.
echo  Undo: the fix for "This operation has been cancelled due to restrictions..."
echo.
echo  This script will:
if defined UOLD echo    - Put the NoControlPanel value back for your user account (0x%UOLD%)
if defined MOLD echo    - Put the NoControlPanel value back for the whole PC (0x%MOLD%)
echo.
echo  After this, Control Panel and Settings are blocked again, the same as
echo  before the fix. Nothing else is changed.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started for user %SID% > "%LOG%"
set "RESULT=PASS"

rem --- Your user account ---
if not defined UOLD goto machine
reg add "%UKEY%" /v NoControlPanel /t REG_DWORD /d 0x%UOLD% /f >> "%LOG%" 2>&1
reg query "%UKEY%" /v NoControlPanel >nul 2>&1
if errorlevel 1 goto userfailed
echo  Put back NoControlPanel for your user account.
rem --- This backup is used up now. A later run of fix.bat saves a new one. ---
del "%UBAK%" >nul 2>&1
goto machine
:userfailed
set "RESULT=FAIL"

rem --- The whole PC ---
:machine
if not defined MOLD goto done
reg add "%MKEY%" /v NoControlPanel /t REG_DWORD /d 0x%MOLD% /f >> "%LOG%" 2>&1
reg query "%MKEY%" /v NoControlPanel >nul 2>&1
if errorlevel 1 goto machinefailed
echo  Put back NoControlPanel for the whole PC.
del "%MBAK%" >nul 2>&1
goto done
:machinefailed
set "RESULT=FAIL"

:done
echo.
if "%RESULT%"=="PASS" echo  PASS: the NoControlPanel value is back, as it was before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the value could not be put back. See undo-controlpanel-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: no backup with the NoControlPanel value is next to this
echo  file. The fix was not run from this folder, it removed nothing, or it
echo  was already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
