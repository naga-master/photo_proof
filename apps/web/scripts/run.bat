@echo off
cd /d "%~dp0.."

echo Starting Web App on http://localhost:3001
echo.

call npm run dev -- --host 0.0.0.0 --port 3001
