@echo off
pushd %~dp0
color c
cd ..
cd DataStream
title Text Module
echo %USERNAME% joined the server at the time %TIME% >> chatlog.txt
cls
REM Remember: some special characters can cause errors, so type ^^ before ^| or ^\ or ^^ to avoid crashes.
:loop
echo ---------------------
type version.txt
echo ---------------------
echo Protected under the GNU APGLv3 software license.
echo:
set /p "msg=Say Something: "
if "%msg%"=="/netcode" (
findstr /i /m /c:"%username%" admin.txt>NUL
if %errorlevel% == 0 (
start cmd /k Call "..\CoreScripts\TargetingModule.bat"
)
)

echo %USERNAME%: %msg% >> chatlog.txt

if "%msg%"=="/trackwipe" (
findstr /i /m /c:"%username%" admin.txt>NUL
if %errorlevel% == 0 (
del /q "..\TrackingData"
goto endmsg
)
)
if "%msg%"=="/post" (
type Post.txt >> chatlog.txt
goto endmsg
)
if "%msg%"=="/admin" (
echo [SERVER] Listing server Admins: >> chatlog.txt
type admin.txt >> chatlog.txt
goto endmsg
) 
if "%msg%"=="/msgwipe" (
findstr /i /m /c:"%username%" admin.txt>NUL
if %errorlevel% == 0 (
break>chatlog.txt
echo [SERVER] Message wipe successful.>> chatlog.txt
echo [SERVER] New chat session initiated by Admin at time %time% on %date%.>> chatlog.txt
goto endmsg
)
)
if "%msg%"=="/cmdwipe" (
findstr /i /m /c:"%username%" admin.txt>NUL
if %errorlevel% == 0 (
break>commands.txt
)
goto endmsg
)
:endmsg
findstr /i /m /c:"%username%" admin.txt>NUL
if %errorlevel% == 0 (
if /i "%msg:~0,1%"=="/" (
echo %username%: %msg% >> commands.txt
))
cls
goto loop