# Build Web Application
# This script builds the Flutter app for web deployment

Write-Host "Building web application..." -ForegroundColor Cyan
Write-Host ""

flutter build web

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Build completed successfully!" -ForegroundColor Green
    Write-Host "Built files are in: build\web\" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To serve the website locally, run:" -ForegroundColor Yellow
    Write-Host "  .\serve-web.ps1" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Build failed" -ForegroundColor Red
    exit 1
}
