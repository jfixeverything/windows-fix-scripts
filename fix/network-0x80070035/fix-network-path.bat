@echo off
setlocal
title Fix: Network error 0x80070035
rem ------------------------------------------------------------------
rem  Fixes error 0x80070035, "The network path was not found",
rem  when you open another PC or a shared folder on your network.
rem  Windows finds other PCs by name with three small services.
rem  Tune-up tools often disable them. This script sets them back
rem  to Manual, the Windows default, and starts them:
rem    - TCP/IP NetBIOS Helper                    (lmhosts)
rem    - Function Discovery Provider Host         (fdPHost)
rem    - Function Discovery Resource Publication  (FDResPub)
rem  Which of them were disabled is noted in
rem  network-services-backup.txt next to this file, for undo.bat.
rem  It does not change the firewall or any sharing setting.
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
echo  Name-finding services right now:
set "OLD="
for %%S in (lmhosts fdPHost FDResPub) do call :show %%S
echo.
echo  This script will set them to Manual and start them.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0network-services-backup.txt" echo DISABLED:%OLD%>"%~dp0network-services-backup.txt"
set "RC=0"
for %%S in (lmhosts fdPHost FDResPub) do (
  sc config %%S start= demand >nul || set "RC=1"
  net start %%S >nul 2>&1
)
for %%S in (lmhosts fdPHost FDResPub) do sc qc %%S | find "DISABLED" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the three services are switched on again.
if "%RC%"=="1" echo  FAIL: a service is still disabled.
echo  Now open the other PC or the shared folder again.
goto done
:show
set "ST=enabled"
sc qc %1 | find "DISABLED" >nul && set "ST=DISABLED" && set "OLD=%OLD% %1"
echo    %1 : %ST%
exit /b
:done
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
