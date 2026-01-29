# Windows Setup Script for Insurance Claim Management System
# Run this script in PowerShell: .\setup-windows.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Insurance Claim Management System" -ForegroundColor Cyan
Write-Host "Windows Setup Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is installed
Write-Host "Checking Flutter installation..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Flutter is installed" -ForegroundColor Green
        flutter --version | Select-Object -First 1
    } else {
        Write-Host "✗ Flutter is not installed or not in PATH" -ForegroundColor Red
        Write-Host "Please install Flutter from: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Yellow
        exit 1
    }
} catch {
    Write-Host "✗ Flutter is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Flutter from: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Installing dependencies..." -ForegroundColor Yellow
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Checking Flutter web support..." -ForegroundColor Yellow
flutter config --enable-web

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup completed successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the app in development mode:" -ForegroundColor Yellow
Write-Host "  .\run-dev.ps1" -ForegroundColor White
Write-Host ""
Write-Host "To build for web:" -ForegroundColor Yellow
Write-Host "  .\build-web.ps1" -ForegroundColor White
Write-Host ""
Write-Host "To serve the built website locally:" -ForegroundColor Yellow
Write-Host "  .\serve-web.ps1" -ForegroundColor White
Write-Host ""
