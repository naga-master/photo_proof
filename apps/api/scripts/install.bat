@echo off
echo Installing API dependencies...

cd /d "%~dp0.."

if not exist ".venv" (
    echo Creating virtual environment...
    python -m venv .venv
)

call .venv\Scripts\activate.bat
pip install --upgrade pip -q
pip install -r requirements.txt

if not exist "uploads" mkdir uploads
if not exist "logs" mkdir logs
if not exist "data" mkdir data

echo API installation complete!
