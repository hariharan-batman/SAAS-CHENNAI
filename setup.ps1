# Run this script to quickly set up and run the SysInd Flutter app

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SysInd Flutter App - Quick Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is installed
Write-Host "Checking Flutter installation..." -ForegroundColor Yellow
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutterCheck) {
    Write-Host "❌ Flutter is not installed!" -ForegroundColor Red
    Write-Host "Please install Flutter from: https://flutter.dev/docs/get-started/install" -ForegroundColor Red
    Write-Host ""
    exit 1
}

Write-Host "✓ Flutter is installed" -ForegroundColor Green
Write-Host ""

# Show Flutter doctor
Write-Host "Running Flutter doctor..." -ForegroundColor Yellow
flutter doctor
Write-Host ""

# Get dependencies
Write-Host "Getting Flutter dependencies..." -ForegroundColor Yellow
flutter pub get
Write-Host ""

# List available devices
Write-Host "Available devices:" -ForegroundColor Yellow
flutter devices
Write-Host ""

# Prompt user
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup complete! Ready to run the app." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the app, use one of these commands:" -ForegroundColor Yellow
Write-Host "  flutter run                    # Run on default device" -ForegroundColor White
Write-Host "  flutter run -d device_id       # Run on specific device" -ForegroundColor White
Write-Host "  flutter run -d chrome          # Run in Chrome browser" -ForegroundColor White
Write-Host ""
Write-Host "To build the app:" -ForegroundColor Yellow
Write-Host "  flutter build apk              # Build Android APK" -ForegroundColor White
Write-Host "  flutter build web              # Build for web" -ForegroundColor White
Write-Host ""

$response = Read-Host "Would you like to run the app now? (y/n)"
if ($response -eq 'y' -or $response -eq 'Y') {
    Write-Host ""
    Write-Host "Starting Flutter app..." -ForegroundColor Green
    flutter run
}
