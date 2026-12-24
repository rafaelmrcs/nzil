@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0..\preview.ps1" -Nonhome
if errorlevel 1 pause
