@echo off
echo Stopping all Photo Proof services...

:: Kill processes by port
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8000 ^| findstr LISTENING') do taskkill /PID %%a /F >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :3001 ^| findstr LISTENING') do taskkill /PID %%a /F >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :5000 ^| findstr LISTENING') do taskkill /PID %%a /F >nul 2>&1

:: Kill by window title
taskkill /FI "WINDOWTITLE eq Photo Proof*" /F >nul 2>&1

echo [OK] All services stopped.
