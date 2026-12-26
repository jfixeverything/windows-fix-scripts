@echo off
setlocal
title Undo: a drive is missing from This PC
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the NoDrives policy value that fix.bat removed, with the
rem  same number it had before, and restarts Windows Explorer. It reads
rem  that number from the backup files fix.bat saved next to itself
rem  (hidden-drive-policy-backup.reg and
rem  hidden-drive-policy-machine-backup.reg). Nothing else is changed.
rem  After this undo, the same drives are hidden in This PC again.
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

set "UBAK=%~dp0hidden-drive-policy-backup.reg"
set "MBAK=%~dp0hidden-drive-policy-machine-backup.reg"
set "LOG=%~dp0undo-hidden-drive-log.txt"

rem --- Read the old number of the value from the backups that fix.bat saved.
rem --- Only this one value is put back, not the rest of the backup.
set "UOLD="
set "MOLD="
if exist "%UBAK%" for /f "tokens=2 delims=:" %%v in ('type "%UBAK%" ^| find /i "NoDrives" ^| find /i "=dword:"') do set "UOLD=%%v"
if exist "%MBAK%" for /f "tokens=2 delims=:" %%v in ('type "%MBAK%" ^| find /i "NoDrives" ^| find /i "=dword:"') do set "MOLD=%%v"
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
echo  Undo: the fix for "a drive is missing from This PC"
echo.
echo  This script will:
if defined UOLD echo    - Put the NoDrives value back for your user account (0x%UOLD%)
if defined MOLD echo    - Put the NoDrives value back for the whole PC (0x%MOLD%)
echo    - Restart Windows Explorer so This PC notices the change
echo      (open folder windows will close; the taskbar comes back by itself)
echo.
echo  After this, the same drives are hidden in This PC again, as before
echo  the fix. The drives and the files on them are not touched.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started for user %SID% > "%LOG%"
set "RESULT=PASS"

rem --- Your user account ---
if not defined UOLD goto machine
reg add "%UKEY%" /v NoDrives /t REG_DWORD /d 0x%UOLD% /f >> "%LOG%" 2>&1
reg query "%UKEY%" /v NoDrives >nul 2>&1
if errorlevel 1 goto userfailed
echo  Put back NoDrives for your user account.
rem --- This backup is used up now. A later run of fix.bat saves a new one. ---
del "%UBAK%" >nul 2>&1
goto machine
:userfailed
set "RESULT=FAIL"

rem --- The whole PC ---
:machine
if not defined MOLD goto restartexplorer
reg add "%MKEY%" /v NoDrives /t REG_DWORD /d 0x%MOLD% /f >> "%LOG%" 2>&1
reg query "%MKEY%" /v NoDrives >nul 2>&1
if errorlevel 1 goto machinefailed
echo  Put back NoDrives for the whole PC.
del "%MBAK%" >nul 2>&1
goto restartexplorer
:machinefailed
set "RESULT=FAIL"

rem --- File Explorer only reads this setting when Explorer starts ---
:restartexplorer
echo  Restarting Windows Explorer...
rem  (Stop-Process ends it in a way that makes Windows start it again by itself)
powershell -NoProfile -Command "Stop-Process -Name explorer -Force" >> "%LOG%" 2>&1
timeout /t 6 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul
if errorlevel 1 echo  Explorer did not come back by itself. Press Ctrl+Shift+Esc, File, Run new task, type explorer.

echo.
if "%RESULT%"=="PASS" echo  PASS: the NoDrives value is back, as it was before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the value could not be put back. See undo-hidden-drive-log.txt next to this file.
echo  Restart needed: no (Explorer was restarted)
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: no backup with the NoDrives value is next to this file.
echo  The fix was not run from this folder, it removed nothing, or it was
echo  already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
