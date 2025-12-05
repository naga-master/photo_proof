@echo off
echo Installing Web App dependencies...

cd /d "%~dp0.."

call npm install

echo Web App installation complete!
