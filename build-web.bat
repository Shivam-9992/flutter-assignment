@echo off
REM Build Web Application (Batch Script)

powershell.exe -ExecutionPolicy Bypass -File "%~dp0build-web.ps1"

pause
