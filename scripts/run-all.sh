#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
PID_DIR="$ROOT_DIR/.pids"

mkdir -p "$PID_DIR"

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║         Photo Proof - Starting All Services       ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Get network IP
get_network_ip() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -n 1
    else
        hostname -I 2>/dev/null | awk '{print $1}' || ip route get 1 | awk '{print $7}' | head -n 1
    fi
}

# Check if port is in use
check_port() {
    local port=$1
    if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; then
        return 0  # Port in use
    fi
    return 1  # Port free
}

# Start API
start_api() {
    echo -e "${YELLOW}Starting API server...${NC}"
    cd "$ROOT_DIR/apps/api"
    
    if check_port 8000; then
        echo -e "${YELLOW}  Port 8000 already in use, skipping API${NC}"
        return
    fi
    
    if [ -d ".venv" ]; then
        source .venv/bin/activate
    elif [ -d "venv" ]; then
        source venv/bin/activate
    fi
    
    nohup python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload > "$ROOT_DIR/logs/api.log" 2>&1 &
    echo $! > "$PID_DIR/api.pid"
    echo -e "${GREEN}✓ API started on port 8000${NC}"
}

# Start Web App
start_web() {
    echo -e "${YELLOW}Starting Web App...${NC}"
    cd "$ROOT_DIR/apps/web"
    
    if check_port 3001; then
        echo -e "${YELLOW}  Port 3001 already in use, skipping Web${NC}"
        return
    fi
    
    nohup npm run dev -- --host 0.0.0.0 --port 3001 > "$ROOT_DIR/logs/web.log" 2>&1 &
    echo $! > "$PID_DIR/web.pid"
    echo -e "${GREEN}✓ Web App started on port 3001${NC}"
}

# Start Admin Panel
start_admin() {
    echo -e "${YELLOW}Starting Admin Panel...${NC}"
    cd "$ROOT_DIR/apps/admin"
    
    if check_port 5000; then
        echo -e "${YELLOW}  Port 5000 already in use, skipping Admin${NC}"
        return
    fi
    
    if [ -d ".venv" ]; then
        source .venv/bin/activate
    elif [ -d "venv" ]; then
        source venv/bin/activate
    fi
    
    nohup python app.py > "$ROOT_DIR/logs/admin.log" 2>&1 &
    echo $! > "$PID_DIR/admin.pid"
    echo -e "${GREEN}✓ Admin Panel started on port 5000${NC}"
}

# Main
main() {
    mkdir -p "$ROOT_DIR/logs"
    
    start_api
    sleep 2
    start_web
    sleep 1
    start_admin
    
    NETWORK_IP=$(get_network_ip)
    
    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║              All Services Started!                ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${BLUE}Access URLs:${NC}"
    echo -e "  Web App:   ${CYAN}http://localhost:3001${NC}"
    echo -e "  API:       ${CYAN}http://localhost:8000${NC}"
    echo -e "  API Docs:  ${CYAN}http://localhost:8000/docs${NC}"
    echo -e "  Admin:     ${CYAN}http://localhost:5000${NC}"
    echo ""
    echo -e "${BLUE}Network Access (same WiFi):${NC}"
    echo -e "  Web App:   ${CYAN}http://${NETWORK_IP}:3001${NC}"
    echo -e "  API:       ${CYAN}http://${NETWORK_IP}:8000${NC}"
    echo ""
    echo -e "${YELLOW}Logs:${NC} $ROOT_DIR/logs/"
    echo -e "${YELLOW}Stop:${NC} ./scripts/stop-all.sh"
    echo ""
}

main
