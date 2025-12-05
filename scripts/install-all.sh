#!/bin/bash
set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║         Photo Proof - Full Installation           ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Detect OS
detect_os() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macos"
    elif [[ -f /etc/debian_version ]]; then
        OS="debian"
    elif [[ -f /etc/redhat-release ]]; then
        OS="redhat"
    elif [[ -f /etc/arch-release ]]; then
        OS="arch"
    else
        OS="linux"
    fi
    echo -e "${BLUE}Detected OS: $OS${NC}"
}

# Check prerequisites
check_prerequisites() {
    echo -e "\n${YELLOW}Checking prerequisites...${NC}"
    
    # Node.js
    if command -v node &> /dev/null; then
        echo -e "${GREEN}✓ Node.js $(node --version)${NC}"
    else
        echo -e "${RED}✗ Node.js not found${NC}"
        echo "  Install from: https://nodejs.org/"
        exit 1
    fi
    
    # Python
    if command -v python3 &> /dev/null; then
        echo -e "${GREEN}✓ Python $(python3 --version | cut -d' ' -f2)${NC}"
    else
        echo -e "${RED}✗ Python 3 not found${NC}"
        exit 1
    fi
    
    # PostgreSQL
    if command -v psql &> /dev/null; then
        echo -e "${GREEN}✓ PostgreSQL installed${NC}"
    else
        echo -e "${YELLOW}⚠ PostgreSQL not found (optional for SQLite mode)${NC}"
    fi
}

# Install API
install_api() {
    echo -e "\n${CYAN}═══ Installing API (FastAPI) ═══${NC}"
    cd "$ROOT_DIR/apps/api"
    
    if [ -f "scripts/install.sh" ]; then
        chmod +x scripts/install.sh
        ./scripts/install.sh
    else
        echo "Creating virtual environment..."
        python3 -m venv .venv
        source .venv/bin/activate
        pip install --upgrade pip -q
        pip install -r requirements.txt -q
        deactivate
    fi
    
    echo -e "${GREEN}✓ API installed${NC}"
}

# Install Web App
install_web() {
    echo -e "\n${CYAN}═══ Installing Web App (React/Vite) ═══${NC}"
    cd "$ROOT_DIR/apps/web"
    
    if [ -f "scripts/install.sh" ]; then
        chmod +x scripts/install.sh
        ./scripts/install.sh
    else
        npm install
    fi
    
    echo -e "${GREEN}✓ Web App installed${NC}"
}

# Install Admin Panel
install_admin() {
    echo -e "\n${CYAN}═══ Installing Admin Panel (Flask) ═══${NC}"
    cd "$ROOT_DIR/apps/admin"
    
    if [ -f "scripts/install.sh" ]; then
        chmod +x scripts/install.sh
        ./scripts/install.sh
    else
        python3 -m venv .venv
        source .venv/bin/activate
        pip install --upgrade pip -q
        pip install -r requirements.txt -q
        deactivate
    fi
    
    echo -e "${GREEN}✓ Admin Panel installed${NC}"
}

# Install Mobile App
install_mobile() {
    echo -e "\n${CYAN}═══ Installing Mobile App (Expo) ═══${NC}"
    cd "$ROOT_DIR/apps/mobile"
    
    if [ -f "scripts/install.sh" ]; then
        chmod +x scripts/install.sh
        ./scripts/install.sh
    else
        npm install
    fi
    
    echo -e "${GREEN}✓ Mobile App installed${NC}"
}

# Main
main() {
    detect_os
    check_prerequisites
    
    echo -e "\n${YELLOW}Installing all applications...${NC}"
    
    install_api
    install_web
    install_admin
    install_mobile
    
    echo -e "\n${GREEN}"
    echo "╔═══════════════════════════════════════════════════╗"
    echo "║         Installation Complete!                    ║"
    echo "╚═══════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "Next steps:"
    echo -e "  1. Set up database: ${CYAN}./scripts/setup-database.sh${NC}"
    echo -e "  2. Start all apps:  ${CYAN}./scripts/run-all.sh${NC}"
    echo ""
}

main
