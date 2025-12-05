@echo off
cd /d "%~dp0.."

if exist ".venv\Scripts\activate.bat" (
    call .venv\Scripts\activate.bat
)

echo Starting Admin Panel on http://localhost:5000
echo.

python app.py
