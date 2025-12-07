pushd %~dp0
REM cscript ..\watcher.vbs
title Launch Module
REM start Batch-Post.png
color b
cd DataHeart
REM cscript Watcher.vbs
cd CoreScripts
start cmd /k Call "%~dp0MessageModule.bat"
start cmd /k Call "%~dp0TrackingModule.bat"
start cmd /k Call "%~dp0TextModule.bat"
exit