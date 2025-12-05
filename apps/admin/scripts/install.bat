@echo off
echo Installing Admin Panel dependencies...

cd /d "%~dp0.."

if not exist ".venv" (
    echo Creating virtual environment...
    python -m venv .venv
)

call .venv\Scripts\activate.bat
pip install --upgrade pip -q
pip install -r requirements.txt

echo Admin Panel installation complete!
