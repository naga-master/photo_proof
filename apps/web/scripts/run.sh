#!/bin/bash

cd "$(dirname "$0")/.."

echo "Starting Web App on http://localhost:3001"
echo ""

npm run dev -- --host 0.0.0.0 --port 3001
