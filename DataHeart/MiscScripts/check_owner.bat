@echo off
REM Usage: call check_owner.bat <file>

setlocal

REM Get the file path from argument
set "targetfile=%~1"

REM Use PowerShell to get the owner
for /f "usebackq tokens=*" %%i in (`powershell -command "(Get-Acl '%targetfile%').Owner"`) do set "owner=%%i"

REM Strip domain part before backslash
for /f "tokens=2 delims=\" %%a in ("%owner%") do set "username=%%a"

REM Return result via environment variable
endlocal & set "fileowner=%username%"
