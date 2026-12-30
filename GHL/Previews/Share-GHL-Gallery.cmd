@echo off
setlocal
set "runtime=python.exe"
if exist "%TEMP%\nzil-paint-2112-59f2\python\python.exe" set "runtime=%TEMP%\nzil-paint-2112-59f2\python\python.exe"
"%runtime%" "%~dp0Share-GHL-Gallery.py"
if errorlevel 1 pause
