@echo off
pushd %~dp0
title Message Module
color a
cd ..
set "targetFile=DataStream\chatlog.txt"
set "tempCopy=MessageData\%username%_last_seen.txt"
rem Make sure the temp copy exists
if not exist "%tempCopy%" type nul > "%tempCopy%"
:loop
rem Compare content
fc /b "%targetFile%" "%tempCopy%" >nul
if errorlevel 1 (
    cls
    type "%targetFile%"
    copy /y "%targetFile%" "%tempCopy%" >nul
)
(PATHPING 127.0.0.1 -n -q 1 -p 250)>NUL
goto loop