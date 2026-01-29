@echo off
REM Serve Built Web Application (Batch Script)

powershell.exe -ExecutionPolicy Bypass -File "%~dp0serve-web.ps1"

pause
