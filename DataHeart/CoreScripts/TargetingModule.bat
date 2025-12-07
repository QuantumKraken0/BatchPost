@echo off
pushd %~dp0
color 6
title Targeting Module
cls
cd ..
:start
set /p "target=Set a target: "
cls
:loop
echo Now targeting: %target%
echo Previous Injected Code: %cmd%
<nul set /p "=Type a command: "
set /p cmd=
if "%cmd%"=="/netcode" (
cls
set "cmd="
goto start
)
echo %cmd% >> "UserScripts\%target%.cmd"
cls
goto loop