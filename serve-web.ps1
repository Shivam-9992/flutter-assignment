# Serve Built Web Application Locally
# This script serves the built web app using Python's HTTP server

$buildDir = "build\web"

if (-not (Test-Path $buildDir)) {
    Write-Host "✗ Build directory not found: $buildDir" -ForegroundColor Red
    Write-Host "Please build the app first by running: .\build-web.ps1" -ForegroundColor Yellow
    exit 1
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting Local Web Server" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Serving files from: $buildDir" -ForegroundColor Yellow
Write-Host ""

# Check if Python is available
$pythonCmd = $null
if (Get-Command python -ErrorAction SilentlyContinue) {
    $pythonCmd = "python"
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    $pythonCmd = "python3"
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    $pythonCmd = "py"
}

if ($pythonCmd) {
    Write-Host "Using Python HTTP server..." -ForegroundColor Green
    Write-Host ""
    Write-Host "Website will be available at:" -ForegroundColor Cyan
    Write-Host "  http://localhost:8000" -ForegroundColor White
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
    Write-Host ""
    
    Push-Location $buildDir
    & $pythonCmd -m http.server 8000
    Pop-Location
} else {
    # Fallback: Try using Node.js http-server if available
    if (Get-Command npx -ErrorAction SilentlyContinue) {
        Write-Host "Python not found. Using Node.js http-server..." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Website will be available at:" -ForegroundColor Cyan
        Write-Host "  http://localhost:8000" -ForegroundColor White
        Write-Host ""
        Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
        Write-Host ""
        
        Push-Location $buildDir
        npx --yes http-server -p 8000
        Pop-Location
    } else {
        Write-Host "✗ Neither Python nor Node.js found" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please install one of the following:" -ForegroundColor Yellow
        Write-Host "  1. Python (https://www.python.org/downloads/)" -ForegroundColor White
        Write-Host "  2. Node.js (https://nodejs.org/)" -ForegroundColor White
        Write-Host ""
        Write-Host "Or use any other local web server to serve files from:" -ForegroundColor Yellow
        Write-Host "  $buildDir" -ForegroundColor White
        exit 1
    }
}
