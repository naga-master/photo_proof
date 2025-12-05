@echo off
setlocal enabledelayedexpansion

echo ============================================
echo      Photo Proof - Database Setup
echo ============================================

set "ROOT_DIR=%~dp0.."
set "DB_NAME=photo_proof"
set "DB_USER=photo_proof_user"
set "DB_PASS=PhotoProof2024!"
set "DB_HOST=localhost"
set "DB_PORT=5432"

:: Check for PostgreSQL
where psql >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo PostgreSQL not found. Options:
    echo   1. Install PostgreSQL and run this script again
    echo   2. Use SQLite (no setup required, just run the app^)
    echo.
    echo To install PostgreSQL:
    echo   Download from https://www.postgresql.org/download/windows/
    echo.
    exit /b 0
)

echo.
echo Creating database user and database...

:: Create user and database using psql
psql -U postgres -c "CREATE USER %DB_USER% WITH PASSWORD '%DB_PASS%';" 2>nul
psql -U postgres -c "CREATE DATABASE %DB_NAME% OWNER %DB_USER%;" 2>nul
psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE %DB_NAME% TO %DB_USER%;" 2>nul

echo [OK] Database setup complete

:: Update .env file
set "ENV_FILE=%ROOT_DIR%\apps\api\.env"
echo Updating %ENV_FILE%...

echo DATABASE_URL=postgresql://%DB_USER%:%DB_PASS%@%DB_HOST%:%DB_PORT%/%DB_NAME%> "%ENV_FILE%.new"
if exist "%ENV_FILE%" (
    findstr /v "DATABASE_URL" "%ENV_FILE%" >> "%ENV_FILE%.new"
)
move /y "%ENV_FILE%.new" "%ENV_FILE%" >nul

echo [OK] Environment file configured

echo.
echo ============================================
echo      Database Setup Complete!
echo ============================================
echo.
echo Connection string:
echo   postgresql://%DB_USER%:%DB_PASS%@%DB_HOST%:%DB_PORT%/%DB_NAME%
echo.

endlocal
