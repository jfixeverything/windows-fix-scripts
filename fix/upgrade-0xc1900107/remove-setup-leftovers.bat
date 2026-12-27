@echo off
setlocal
title Fix: Upgrade error 0xC1900107
rem ------------------------------------------------------------------
rem  Fixes upgrade error 0xC1900107, "A cleanup operation from a
rem  previous installation attempt is still pending".
rem  A feature update that failed, or was cancelled, leaves hidden
rem  setup folders on drive C. The next attempt refuses to start
rem  while they are there. Restart the PC first; often that
rem  finishes the cleanup. If not, this script deletes them:
rem      C:\$WINDOWS.~BT   and   C:\$WINDOWS.~WS
rem  These hold only setup files, which Windows downloads again.
rem  It does NOT touch C:\Windows.old (your way back to the
rem  previous version) or any personal file.
rem  Deleted setup files cannot be brought back, so undo.bat has
rem  nothing to do.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Leftover setup folders on drive C:
set "FOUND=0"
if exist "C:\$WINDOWS.~BT" (echo    C:\$WINDOWS.~BT & set "FOUND=1")
if exist "C:\$WINDOWS.~WS" (echo    C:\$WINDOWS.~WS & set "FOUND=1")
if "%FOUND%"=="0" echo    (none)
echo.
echo  This script will delete them. Windows.old and your files are not touched.
echo.
if "%AUTO%"=="0" pause
for %%D in ("C:\$WINDOWS.~BT" "C:\$WINDOWS.~WS") do if exist %%D (
  takeown /f %%D /r /d y >nul 2>&1
  icacls %%D /grant *S-1-5-32-544:F /t /c /q >nul 2>&1
  rd /s /q %%D
)
set "RC=0"
if exist "C:\$WINDOWS.~BT" set "RC=1"
if exist "C:\$WINDOWS.~WS" set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: no leftover setup folders are left.
if "%RC%"=="1" echo  FAIL: a folder could not be deleted. Restart the PC and run this again.
echo  Now restart the PC, then start the update again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
