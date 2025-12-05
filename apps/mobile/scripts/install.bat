@echo off
echo Installing Mobile App dependencies...

cd /d "%~dp0.."

call npm install

echo Mobile App installation complete!
echo.
echo To run on iOS simulator: npm run ios
echo To run on Android emulator: npm run android
echo To run on web: npm run web
