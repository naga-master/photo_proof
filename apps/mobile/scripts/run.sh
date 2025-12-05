#!/bin/bash

cd "$(dirname "$0")/.."

echo "Starting Expo development server..."
echo ""
echo "Options:"
echo "  Press 'i' for iOS simulator"
echo "  Press 'a' for Android emulator"
echo "  Press 'w' for web browser"
echo "  Scan QR code with Expo Go app"
echo ""

npx expo start
