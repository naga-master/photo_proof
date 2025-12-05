# Photo Proof - Database Setup (PowerShell)
$ErrorActionPreference = "Continue"

$RootDir = Split-Path -Parent $PSScriptRoot
$DbName = "photo_proof"
$DbUser = "photo_proof_user"
$DbPass = "PhotoProof2024!"
$DbHost = "localhost"
$DbPort = "5432"

Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "     Photo Proof - Database Setup" -ForegroundColor Cyan
Write-Host "============================================`n" -ForegroundColor Cyan

# Check for PostgreSQL
$psqlPath = Get-Command psql -ErrorAction SilentlyContinue
if (-not $psqlPath) {
    Write-Host "PostgreSQL not found. Options:" -ForegroundColor Yellow
    Write-Host "  1. Install PostgreSQL and run this script again"
    Write-Host "  2. Use SQLite (no setup required, just run the app)"
    Write-Host ""
    Write-Host "To install PostgreSQL:"
    Write-Host "  Download from https://www.postgresql.org/download/windows/"
    exit 0
}

Write-Host "Creating database user and database..." -ForegroundColor Yellow

# Create user and database
$env:PGPASSWORD = "postgres"
& psql -U postgres -c "CREATE USER $DbUser WITH PASSWORD '$DbPass';" 2>$null
& psql -U postgres -c "CREATE DATABASE $DbName OWNER $DbUser;" 2>$null
& psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE $DbName TO $DbUser;" 2>$null

Write-Host "[OK] Database setup complete" -ForegroundColor Green

# Update .env file
$envFile = "$RootDir\apps\api\.env"
$dbUrl = "DATABASE_URL=postgresql://${DbUser}:${DbPass}@${DbHost}:${DbPort}/${DbName}"

if (Test-Path $envFile) {
    $content = Get-Content $envFile | Where-Object { $_ -notmatch "^DATABASE_URL=" }
    $content = @($dbUrl) + $content
    $content | Set-Content $envFile
} else {
    @"
$dbUrl
SECRET_KEY=change-this-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
ENVIRONMENT=development
"@ | Set-Content $envFile
}

Write-Host "[OK] Environment file configured" -ForegroundColor Green

Write-Host "`n============================================" -ForegroundColor Green
Write-Host "      Database Setup Complete!" -ForegroundColor Green
Write-Host "============================================`n" -ForegroundColor Green

Write-Host "Connection string:"
Write-Host "  postgresql://${DbUser}:${DbPass}@${DbHost}:${DbPort}/${DbName}" -ForegroundColor Cyan
Write-Host ""
