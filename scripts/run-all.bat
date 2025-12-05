@echo off
setlocal enabledelayedexpansion

echo ============================================
echo    Photo Proof - Starting All Services
echo ============================================

set "ROOT_DIR=%~dp0.."

if not exist "%ROOT_DIR%\logs" mkdir "%ROOT_DIR%\logs"

:: Start API
echo.
echo Starting API server...
cd /d "%ROOT_DIR%\apps\api"
if exist ".venv\Scripts\activate.bat" (
    start "Photo Proof API" cmd /c ".venv\Scripts\activate.bat && python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"
) else (
    start "Photo Proof API" cmd /c "python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"
)
echo [OK] API starting on port 8000

:: Wait a bit
timeout /t 3 /nobreak >nul

:: Start Web App
echo.
echo Starting Web App...
cd /d "%ROOT_DIR%\apps\web"
start "Photo Proof Web" cmd /c "npm run dev -- --host 0.0.0.0 --port 3001"
echo [OK] Web App starting on port 3001

:: Wait a bit
timeout /t 2 /nobreak >nul

:: Start Admin Panel
echo.
echo Starting Admin Panel...
cd /d "%ROOT_DIR%\apps\admin"
if exist ".venv\Scripts\activate.bat" (
    start "Photo Proof Admin" cmd /c ".venv\Scripts\activate.bat && python app.py"
) else (
    start "Photo Proof Admin" cmd /c "python app.py"
)
echo [OK] Admin Panel starting on port 5000

echo.
echo ============================================
echo        All Services Started!
echo ============================================
echo.
echo Access URLs:
echo   Web App:   http://localhost:3001
echo   API:       http://localhost:8000
echo   API Docs:  http://localhost:8000/docs
echo   Admin:     http://localhost:5000
echo.
echo To stop: Close the terminal windows or run scripts\stop-all.bat
echo.

endlocal
