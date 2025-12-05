#!/bin/bash
set -e

echo "Installing Web App dependencies..."

cd "$(dirname "$0")/.."

npm install

echo "Web App installation complete!"
