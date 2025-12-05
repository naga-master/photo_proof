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
echo "║         Photo Proof - Database Setup              ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Default values
DB_NAME="photo_proof"
DB_USER="photo_proof_user"
DB_PASS="PhotoProof2024!"
DB_HOST="localhost"
DB_PORT="5432"

# Check for PostgreSQL
if ! command -v psql &> /dev/null; then
    echo -e "${YELLOW}PostgreSQL not found. Options:${NC}"
    echo "  1. Install PostgreSQL and run this script again"
    echo "  2. Use SQLite (no setup required, just run the app)"
    echo ""
    echo -e "${BLUE}To install PostgreSQL:${NC}"
    echo "  macOS:  brew install postgresql@15 && brew services start postgresql@15"
    echo "  Ubuntu: sudo apt install postgresql postgresql-contrib"
    echo "  Windows: Download from https://www.postgresql.org/download/windows/"
    exit 0
fi

echo -e "${YELLOW}Setting up PostgreSQL database...${NC}"
echo ""

# Check if PostgreSQL is running
if ! pg_isready -h $DB_HOST -p $DB_PORT &> /dev/null; then
    echo -e "${RED}PostgreSQL is not running.${NC}"
    echo "Start it with:"
    echo "  macOS:  brew services start postgresql@15"
    echo "  Linux:  sudo systemctl start postgresql"
    exit 1
fi

echo -e "${GREEN}✓ PostgreSQL is running${NC}"

# Create user and database
echo -e "${YELLOW}Creating database user and database...${NC}"

# Try to create user (ignore if exists)
sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS';" 2>/dev/null || \
    psql -U postgres -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS';" 2>/dev/null || \
    echo "User may already exist, continuing..."

# Create database (ignore if exists)
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;" 2>/dev/null || \
    psql -U postgres -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;" 2>/dev/null || \
    echo "Database may already exist, continuing..."

# Grant privileges
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER;" 2>/dev/null || \
    psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER;" 2>/dev/null || true

echo -e "${GREEN}✓ Database setup complete${NC}"

# Create/update .env file
ENV_FILE="$ROOT_DIR/apps/api/.env"
if [ -f "$ENV_FILE" ]; then
    echo -e "${YELLOW}Updating DATABASE_URL in $ENV_FILE${NC}"
    if grep -q "DATABASE_URL" "$ENV_FILE"; then
        sed -i.bak "s|DATABASE_URL=.*|DATABASE_URL=postgresql://$DB_USER:$DB_PASS@$DB_HOST:$DB_PORT/$DB_NAME|" "$ENV_FILE"
    else
        echo "DATABASE_URL=postgresql://$DB_USER:$DB_PASS@$DB_HOST:$DB_PORT/$DB_NAME" >> "$ENV_FILE"
    fi
else
    echo -e "${YELLOW}Creating $ENV_FILE${NC}"
    cat > "$ENV_FILE" << EOF
DATABASE_URL=postgresql://$DB_USER:$DB_PASS@$DB_HOST:$DB_PORT/$DB_NAME
SECRET_KEY=change-this-in-production-$(openssl rand -hex 16)
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
ENVIRONMENT=development
EOF
fi

echo -e "${GREEN}✓ Environment file configured${NC}"

# Run migrations
echo -e "${YELLOW}Running database migrations...${NC}"
cd "$ROOT_DIR/apps/api"

if [ -d ".venv" ]; then
    source .venv/bin/activate
elif [ -d "venv" ]; then
    source venv/bin/activate
fi

if [ -d "migrations" ]; then
    alembic upgrade head 2>/dev/null || echo "Migrations may already be applied"
fi

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║         Database Setup Complete!                  ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "Connection string:"
echo -e "  ${CYAN}postgresql://$DB_USER:$DB_PASS@$DB_HOST:$DB_PORT/$DB_NAME${NC}"
echo ""
