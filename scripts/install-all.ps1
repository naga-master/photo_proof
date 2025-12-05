# Photo Proof - Full Installation (PowerShell)
$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $PSScriptRoot

Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "     Photo Proof - Full Installation" -ForegroundColor Cyan
Write-Host "============================================`n" -ForegroundColor Cyan

# Check Node.js
try {
    $nodeVersion = node --version
    Write-Host "[OK] Node.js $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js not found. Install from https://nodejs.org/" -ForegroundColor Red
    exit 1
}

# Check Python
try {
    $pythonVersion = python --version
    Write-Host "[OK] $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Python not found." -ForegroundColor Red
    exit 1
}

# Install API
Write-Host "`n=== Installing API (FastAPI) ===" -ForegroundColor Yellow
Set-Location "$RootDir\apps\api"
if (Test-Path "scripts\install.ps1") {
    & .\scripts\install.ps1
} else {
    python -m venv .venv
    & .\.venv\Scripts\Activate.ps1
    pip install --upgrade pip -q
    pip install -r requirements.txt -q
    deactivate
}
Write-Host "[OK] API installed" -ForegroundColor Green

# Install Web App
Write-Host "`n=== Installing Web App (React/Vite) ===" -ForegroundColor Yellow
Set-Location "$RootDir\apps\web"
if (Test-Path "scripts\install.ps1") {
    & .\scripts\install.ps1
} else {
    npm install
}
Write-Host "[OK] Web App installed" -ForegroundColor Green

# Install Admin Panel
Write-Host "`n=== Installing Admin Panel (Flask) ===" -ForegroundColor Yellow
Set-Location "$RootDir\apps\admin"
if (Test-Path "scripts\install.ps1") {
    & .\scripts\install.ps1
} else {
    python -m venv .venv
    & .\.venv\Scripts\Activate.ps1
    pip install --upgrade pip -q
    pip install -r requirements.txt -q
    deactivate
}
Write-Host "[OK] Admin Panel installed" -ForegroundColor Green

# Install Mobile App
Write-Host "`n=== Installing Mobile App (Expo) ===" -ForegroundColor Yellow
Set-Location "$RootDir\apps\mobile"
if (Test-Path "scripts\install.ps1") {
    & .\scripts\install.ps1
} else {
    npm install
}
Write-Host "[OK] Mobile App installed" -ForegroundColor Green

Write-Host "`n============================================" -ForegroundColor Green
Write-Host "      Installation Complete!" -ForegroundColor Green
Write-Host "============================================`n" -ForegroundColor Green

Write-Host "Next steps:"
Write-Host "  1. Set up database: .\scripts\setup-database.ps1" -ForegroundColor Cyan
Write-Host "  2. Start all apps:  .\scripts\run-all.ps1" -ForegroundColor Cyan
Write-Host ""
