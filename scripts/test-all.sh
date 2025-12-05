#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║         Photo Proof - Running All Tests           ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

FAILED=0

# Test API
echo -e "\n${YELLOW}═══ Testing API ═══${NC}"
cd "$ROOT_DIR/apps/api"
if [ -d ".venv" ]; then
    source .venv/bin/activate
elif [ -d "venv" ]; then
    source venv/bin/activate
fi

if pytest --tb=short; then
    echo -e "${GREEN}✓ API tests passed${NC}"
else
    echo -e "${RED}✗ API tests failed${NC}"
    FAILED=1
fi

# Test Web App
echo -e "\n${YELLOW}═══ Testing Web App ═══${NC}"
cd "$ROOT_DIR/apps/web"
if npm test -- --run; then
    echo -e "${GREEN}✓ Web tests passed${NC}"
else
    echo -e "${RED}✗ Web tests failed${NC}"
    FAILED=1
fi

# Summary
echo ""
if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║            All Tests Passed!                      ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════════╝${NC}"
else
    echo -e "${RED}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${RED}║            Some Tests Failed!                     ║${NC}"
    echo -e "${RED}╚═══════════════════════════════════════════════════╝${NC}"
    exit 1
fi
