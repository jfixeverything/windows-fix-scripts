@echo off
setlocal
title Fix: Unable to connect to the proxy server
rem ------------------------------------------------------------------
rem  Turns off a leftover proxy for your user account and resets the
rem  system (WinHTTP) proxy. A backup of the settings is saved first.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings"
set "LOG=%~dp0fix-proxy-log.txt"
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
if /i "%~1"=="/winhttp" goto winhttp

echo.
echo  Fix: ERR_PROXY_CONNECTION_FAILED / "Unable to connect to the proxy server"
echo.
echo  Your current proxy settings:
reg query "%KEY%" /v ProxyEnable 2>nul | find "ProxyEnable"
reg query "%KEY%" /v ProxyServer 2>nul | find "ProxyServer"
reg query "%KEY%" /v AutoConfigURL 2>nul | find "AutoConfigURL"
echo.
echo  This script will:
echo    1. Save a backup of these settings next to this file
echo    2. Turn the proxy off and remove the proxy address and setup script
echo    3. Reset the system proxy too, if one is set (asks for administrator rights)
echo.
echo  Do NOT run this on a work PC that needs a company proxy to go online.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"

rem --- for undo.bat: the backup of the first run is kept, a second run must not replace it
if not exist "%~dp0proxy-settings-backup.reg" reg export "%KEY%" "%~dp0proxy-settings-backup.reg" /y >nul
echo  Backup saved: proxy-settings-backup.reg
reg add "%KEY%" /v ProxyEnable /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg delete "%KEY%" /v ProxyServer /f >> "%LOG%" 2>&1
reg delete "%KEY%" /v AutoConfigURL /f >> "%LOG%" 2>&1
echo  Proxy turned off for this user.

netsh winhttp show proxy | find "Direct access" >nul
if not errorlevel 1 goto verify
echo  A system proxy is also set. Resetting it...
rem --- for undo.bat: remember the system proxy before it is reset
if not exist "%~dp0winhttp-proxy-before.txt" netsh winhttp show proxy > "%~dp0winhttp-proxy-before.txt"
net session >nul 2>&1
if errorlevel 1 goto elevate
netsh winhttp reset proxy >> "%LOG%" 2>&1
goto verify
:elevate
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/winhttp' -Verb RunAs -Wait"
goto verify

:winhttp
netsh winhttp reset proxy >nul 2>&1
exit /b

:verify
set "RESULT=PASS"
reg query "%KEY%" /v ProxyEnable | find "0x1" >nul && set "RESULT=FAIL"
netsh winhttp show proxy | find "Direct access" >nul || set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: no proxy is set. Close your browser, open it again and reload the page.
if "%RESULT%"=="FAIL" echo  FAIL: a proxy is still set. See the log next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
