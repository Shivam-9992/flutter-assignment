@echo off
REM Windows Batch Script for Setup
REM This script calls the PowerShell setup script

echo ========================================
echo Insurance Claim Management System
echo Windows Setup
echo ========================================
echo.

powershell.exe -ExecutionPolicy Bypass -File "%~dp0setup-windows.ps1"

pause
