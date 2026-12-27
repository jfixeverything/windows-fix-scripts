@echo off
setlocal
title Windows error code lookup
rem ------------------------------------------------------------------
rem  Looks up what a Windows error code means, for example
rem  0x80070005. It only asks Windows' own built-in table, with
rem  the command:  certutil -error CODE
rem  It changes nothing on the PC and needs no administrator rights.
rem  Some code families (for example Windows Update codes that
rem  start with 0x8024) are not in that table. For those the tool
rem  just repeats the code, and you have to search it online.
rem  Usage: double-click, type a code, press Enter.
rem  /auto = look up 0x80070005 and save the answer in
rem          error-code-result.txt next to this file (for testing).
rem ------------------------------------------------------------------
if /i "%~1"=="/auto" goto auto
:ask
echo.
echo  Type a Windows error code, for example 0x80070005, and press Enter.
echo  To quit, press Enter on an empty line.
echo.
set "CODE="
set /p "CODE=  Code: "
if not defined CODE exit /b 0
echo.
certutil -error "%CODE%" | find /v "CertUtil:"
goto ask
:auto
certutil -error 0x80070005 > "%~dp0error-code-result.txt"
exit /b %errorlevel%
