#!/bin/bash
set -e

echo "Installing Mobile App dependencies..."

cd "$(dirname "$0")/.."

npm install

# Install Expo CLI globally if not present
if ! command -v expo &> /dev/null; then
    echo "Installing Expo CLI..."
    npm install -g expo-cli
fi

echo "Mobile App installation complete!"
echo ""
echo "To run on iOS simulator: npm run ios"
echo "To run on Android emulator: npm run android"
echo "To run on web: npm run web"
