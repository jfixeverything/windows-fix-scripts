@echo off
setlocal
title Undo: Unable to connect to the proxy server
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the proxy settings of your user account (proxy on or off,
rem  proxy address, setup script) as they were before fix.bat ran.
rem  It reads them from proxy-settings-backup.reg next to this file.
rem  If the fix also reset the system (WinHTTP) proxy, that one is put
rem  back from winhttp-proxy-before.txt (asks for administrator rights).
rem  If the backup file is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings"
set "BK=%~dp0proxy-settings-backup.reg"
set "WH=%~dp0winhttp-proxy-before.txt"
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
if /i "%~1"=="/winhttp" goto winhttp

echo.
echo  Undo: put the proxy settings back as they were before the fix
echo.
if not exist "%BK%" goto nobackup

rem --- Read the three old values from the backup file ---
set "OLDENABLE="
set "OLDSERVER="
set "OLDURL="
for /f "tokens=2 delims=:" %%v in ('type "%BK%" ^| find /i """ProxyEnable""=dword:"') do if not defined OLDENABLE set "OLDENABLE=%%v"
for /f "tokens=1* delims==" %%a in ('type "%BK%" ^| find /i """ProxyServer""="') do if not defined OLDSERVER set "OLDSERVER=%%~b"
for /f "tokens=1* delims==" %%a in ('type "%BK%" ^| find /i """AutoConfigURL""="') do if not defined OLDURL set "OLDURL=%%~b"
rem --- a .reg file writes every backslash twice ---
if defined OLDSERVER set "OLDSERVER=%OLDSERVER:\\=\%"
if defined OLDURL set "OLDURL=%OLDURL:\\=\%"

rem --- Read the old system proxy, if the fix saved one ---
set "WPROXY="
set "WBYPASS="
if exist "%WH%" call :readwinhttp

if not defined OLDENABLE if not defined OLDSERVER if not defined OLDURL if not defined WPROXY goto empty

echo  Saved before the fix:
if defined OLDENABLE echo    Proxy switch (1 = on)  : 0x%OLDENABLE%
if defined OLDSERVER echo    Proxy address          : "%OLDSERVER%"
if defined OLDURL echo    Setup script           : "%OLDURL%"
if defined WPROXY echo    System (WinHTTP) proxy : "%WPROXY%"
echo.
echo  This script will:
echo    1. Put these values back for your user account
echo    2. Put the system proxy back too, if one is listed above
echo       (that part asks for administrator rights)
echo.
echo  If that proxy was the dead one, websites will stop loading again.
echo.
if "%AUTO%"=="0" pause

set "RESULT=PASS"
if defined OLDENABLE reg add "%KEY%" /v ProxyEnable /t REG_DWORD /d 0x%OLDENABLE% /f >nul 2>&1 || set "RESULT=FAIL"
if defined OLDSERVER reg add "%KEY%" /v ProxyServer /t REG_SZ /d "%OLDSERVER%" /f >nul 2>&1 || set "RESULT=FAIL"
if defined OLDURL reg add "%KEY%" /v AutoConfigURL /t REG_SZ /d "%OLDURL%" /f >nul 2>&1 || set "RESULT=FAIL"
echo  Proxy settings of your user account put back.

if not defined WPROXY goto verify
echo  Putting the system proxy back...
net session >nul 2>&1
if errorlevel 1 goto elevate
call :setwinhttp
goto verify
:elevate
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/winhttp' -Verb RunAs -Wait"
goto verify

rem --- Check the result ---
:verify
if defined OLDENABLE call :checkenable
if not defined WPROXY goto report
netsh winhttp show proxy | find "Direct access" >nul
if not errorlevel 1 set "RESULT=FAIL"
:report
echo.
if "%RESULT%"=="PASS" echo  PASS: the proxy settings are back as they were before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: not every setting could be put back. Open Settings, Network, Proxy and check them by hand.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nobackup
echo  NOTHING TO UNDO: proxy-settings-backup.reg is not next to this file,
echo  so the fix was not run from this folder. Nothing was changed.
goto nothingend
:empty
echo  NOTHING TO UNDO: the backup holds no proxy settings. Nothing was changed.
:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0

rem --- The part that runs with administrator rights ---
:winhttp
if not exist "%WH%" exit /b
call :readwinhttp
if defined WPROXY call :setwinhttp
exit /b

:readwinhttp
for /f "tokens=1* delims=:" %%a in ('findstr /c:"Proxy Server" "%WH%"') do set "WPROXY=%%b"
for /f "tokens=1* delims=:" %%a in ('findstr /c:"Bypass List" "%WH%"') do set "WBYPASS=%%b"
if defined WPROXY for /f "tokens=*" %%x in ("%WPROXY%") do set "WPROXY=%%x"
if defined WBYPASS for /f "tokens=*" %%x in ("%WBYPASS%") do set "WBYPASS=%%x"
if /i "%WBYPASS%"=="(none)" set "WBYPASS="
exit /b

:setwinhttp
if defined WBYPASS netsh winhttp set proxy proxy-server="%WPROXY%" bypass-list="%WBYPASS%" >nul 2>&1
if not defined WBYPASS netsh winhttp set proxy proxy-server="%WPROXY%" >nul 2>&1
exit /b

:checkenable
set "NOWENABLE="
for /f "tokens=3" %%v in ('reg query "%KEY%" /v ProxyEnable 2^>nul ^| find "REG_DWORD"') do set "NOWENABLE=%%v"
if not defined NOWENABLE set "RESULT=FAIL"
if not defined NOWENABLE exit /b
set /a "WANTNUM=0x%OLDENABLE%"
set /a "NOWNUM=%NOWENABLE%"
if not "%WANTNUM%"=="%NOWNUM%" set "RESULT=FAIL"
exit /b
