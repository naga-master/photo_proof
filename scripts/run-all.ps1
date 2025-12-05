# Photo Proof - Start All Services (PowerShell)
$RootDir = Split-Path -Parent $PSScriptRoot

Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "   Photo Proof - Starting All Services" -ForegroundColor Cyan
Write-Host "============================================`n" -ForegroundColor Cyan

# Create logs directory
New-Item -ItemType Directory -Force -Path "$RootDir\logs" | Out-Null

# Start API
Write-Host "Starting API server..." -ForegroundColor Yellow
$apiPath = "$RootDir\apps\api"
Start-Process -FilePath "cmd.exe" -ArgumentList "/c cd /d `"$apiPath`" && .venv\Scripts\activate.bat && python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload" -WindowStyle Normal
Write-Host "[OK] API starting on port 8000" -ForegroundColor Green

Start-Sleep -Seconds 3

# Start Web App
Write-Host "`nStarting Web App..." -ForegroundColor Yellow
$webPath = "$RootDir\apps\web"
Start-Process -FilePath "cmd.exe" -ArgumentList "/c cd /d `"$webPath`" && npm run dev -- --host 0.0.0.0 --port 3001" -WindowStyle Normal
Write-Host "[OK] Web App starting on port 3001" -ForegroundColor Green

Start-Sleep -Seconds 2

# Start Admin Panel
Write-Host "`nStarting Admin Panel..." -ForegroundColor Yellow
$adminPath = "$RootDir\apps\admin"
Start-Process -FilePath "cmd.exe" -ArgumentList "/c cd /d `"$adminPath`" && .venv\Scripts\activate.bat && python app.py" -WindowStyle Normal
Write-Host "[OK] Admin Panel starting on port 5000" -ForegroundColor Green

Write-Host "`n============================================" -ForegroundColor Green
Write-Host "       All Services Started!" -ForegroundColor Green
Write-Host "============================================`n" -ForegroundColor Green

Write-Host "Access URLs:"
Write-Host "  Web App:   http://localhost:3001" -ForegroundColor Cyan
Write-Host "  API:       http://localhost:8000" -ForegroundColor Cyan
Write-Host "  API Docs:  http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host "  Admin:     http://localhost:5000" -ForegroundColor Cyan
Write-Host ""
Write-Host "To stop: Close the terminal windows or run .\scripts\stop-all.ps1"
Write-Host ""
