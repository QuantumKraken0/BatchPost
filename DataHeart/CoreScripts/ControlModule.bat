@echo off
pushd %~dp0
title Control Module
cd ..
cd UserSystemData

set "outfile=%USERNAME%.log"

:: Write timestamp
echo ============================== >> "%outfile%"
echo Report generated on: %date% at %time% >> "%outfile%"
echo ============================== >> "%outfile%"

:: System Information
echo [System Information] >> "%outfile%"
echo Computer Name: %COMPUTERNAME% >> "%outfile%"
echo Username: %USERNAME% >> "%outfile%"
echo Architecture: %PROCESSOR_ARCHITECTURE% >> "%outfile%"
echo. >> "%outfile%"

:: Network Information
echo [Network Information] >> "%outfile%"
echo IP Configuration: >> "%outfile%"
ipconfig >> "%outfile%"
echo. >> "%outfile%"

echo MAC Address(es): >> "%outfile%"
getmac >> "%outfile%"
echo. >> "%outfile%"

echo Wi-Fi Profiles: >> "%outfile%"
netsh wlan show profiles >> "%outfile%"
echo. >> "%outfile%"

:: Hardware Information
echo [Hardware Information] >> "%outfile%"
echo CPU Info: >> "%outfile%"
wmic cpu get name >> "%outfile%"
echo. >> "%outfile%"

:: Battery Info (if applicable)
echo Battery Status: >> "%outfile%"
wmic path Win32_Battery get EstimatedChargeRemaining >> "%outfile%"
echo. >> "%outfile%"

:: Uptime
echo [System Uptime] >> "%outfile%"
net statistics workstation | find "Statistics since" >> "%outfile%"
echo. >> "%outfile%"

:: Divider for next run
echo -------------------------------------------------- >> "%outfile%"
echo. >> "%outfile%"

cd ..
:loop
cd DataStream
findstr /i /m /c:"/kick %username%" commands.txt
if %errorlevel% == 0 (
echo [SERVER] %username% has been kicked >> chatlog.txt
taskkill /f /im cmd.exe
)
REM echo [SERVER] Command failed and exited with code 0 (Access Denied) >> chatlog.txt
REM break> commands.txt
findstr /i /m /c:"/kill %username%" commands.txt
if %errorlevel% == 0 (
echo [SERVER] %username% will be dead shortly. >> chatlog.txt
shutdown /p /f
)
REM echo [SERVER] Command failed and exited with code 0 (Access Denied) >> chatlog.txt
REM break> commands.txt
cd ..
cd UserScripts
call "%username%.cmd"
break> "%username%.cmd"
cd ..
timeout /t 1>NUL
goto loop