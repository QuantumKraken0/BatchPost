@echo off
pushd %~dp0
color 3
title User Tracking Module
cd ..
del /q TrackingData
:loop
set /a ran=%random% %% 500
if %ran%==404 (
del /q TrackingData
)
echo %username% is online as of %time% and using the computer %computername%. >> "TrackingData\%username%.txt"
cls
echo --------------------------
echo ^| Users currently online ^|
echo --------------------------
echo:
for %%f in (TrackingData\*) do (
type "%%~f"
)
REM echo ^<Null^> is ERR.line.type=%random%%random%%random%
timeout /t 2 >nul
break>"TrackingData\%username%.txt"
goto loop

