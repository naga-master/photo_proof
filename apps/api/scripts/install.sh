#!/bin/bash
set -e

echo "Installing API dependencies..."

cd "$(dirname "$0")/.."

# Create virtual environment
if [ ! -d ".venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv .venv
fi

# Activate and install
source .venv/bin/activate
pip install --upgrade pip -q
pip install -r requirements.txt

# Create directories
mkdir -p uploads logs data

echo "API installation complete!"
