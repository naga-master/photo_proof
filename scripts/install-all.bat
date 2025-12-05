@echo off
setlocal enabledelayedexpansion

echo ============================================
echo      Photo Proof - Full Installation
echo ============================================

set "ROOT_DIR=%~dp0.."

:: Check Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js not found. Install from https://nodejs.org/
    exit /b 1
)
echo [OK] Node.js found

:: Check Python
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found.
    exit /b 1
)
echo [OK] Python found

:: Install API
echo.
echo === Installing API (FastAPI) ===
cd /d "%ROOT_DIR%\apps\api"
if exist "scripts\install.bat" (
    call scripts\install.bat
) else (
    python -m venv .venv
    call .venv\Scripts\activate.bat
    pip install --upgrade pip -q
    pip install -r requirements.txt -q
    call deactivate
)
echo [OK] API installed

:: Install Web App
echo.
echo === Installing Web App (React/Vite) ===
cd /d "%ROOT_DIR%\apps\web"
if exist "scripts\install.bat" (
    call scripts\install.bat
) else (
    call npm install
)
echo [OK] Web App installed

:: Install Admin Panel
echo.
echo === Installing Admin Panel (Flask) ===
cd /d "%ROOT_DIR%\apps\admin"
if exist "scripts\install.bat" (
    call scripts\install.bat
) else (
    python -m venv .venv
    call .venv\Scripts\activate.bat
    pip install --upgrade pip -q
    pip install -r requirements.txt -q
    call deactivate
)
echo [OK] Admin Panel installed

:: Install Mobile App
echo.
echo === Installing Mobile App (Expo) ===
cd /d "%ROOT_DIR%\apps\mobile"
if exist "scripts\install.bat" (
    call scripts\install.bat
) else (
    call npm install
)
echo [OK] Mobile App installed

echo.
echo ============================================
echo      Installation Complete!
echo ============================================
echo.
echo Next steps:
echo   1. Set up database: scripts\setup-database.bat
echo   2. Start all apps:  scripts\run-all.bat
echo.

endlocal
