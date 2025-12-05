#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
PID_DIR="$ROOT_DIR/.pids"

echo -e "${YELLOW}Stopping all Photo Proof services...${NC}"

# Stop by PID files
stop_by_pid() {
    local name=$1
    local pid_file="$PID_DIR/$name.pid"
    
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        if kill -0 $pid 2>/dev/null; then
            kill $pid 2>/dev/null
            echo -e "${GREEN}✓ Stopped $name (PID: $pid)${NC}"
        fi
        rm -f "$pid_file"
    fi
}

# Stop by port
stop_by_port() {
    local port=$1
    local name=$2
    local pids=$(lsof -ti :$port 2>/dev/null)
    
    if [ -n "$pids" ]; then
        echo "$pids" | xargs kill 2>/dev/null
        echo -e "${GREEN}✓ Stopped $name on port $port${NC}"
    fi
}

# Stop using PIDs first
stop_by_pid "api"
stop_by_pid "web"
stop_by_pid "admin"

# Then stop by port as fallback
stop_by_port 8000 "API"
stop_by_port 3001 "Web App"
stop_by_port 5000 "Admin Panel"
stop_by_port 8081 "Mobile (Expo)"

# Kill any remaining node/python processes for this project
pkill -f "uvicorn app.main:app" 2>/dev/null
pkill -f "vite.*--port 3001" 2>/dev/null

echo -e "${GREEN}All services stopped.${NC}"
