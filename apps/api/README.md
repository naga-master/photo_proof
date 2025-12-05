# Photo Proof API

FastAPI backend providing RESTful APIs for the Photo Proof platform.

## Tech Stack

- **FastAPI** with Python 3.11+
- **SQLAlchemy 2.0** ORM
- **PostgreSQL** (or SQLite for development)
- **Alembic** for migrations
- **JWT** authentication
- **Pillow** for image processing

## Features

- User authentication (JWT tokens)
- Studio management (multi-tenant)
- Project & gallery management
- Photo uploads with variants (thumbnails, watermarked)
- Client management
- Contract generation and signing
- Comments and selections
- Invoice generation

## Quick Start

```bash
# Install dependencies
./scripts/install.sh

# Start development server
./scripts/run.sh
```

Or manually:
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

## API Documentation

Once running, visit:
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## Environment Variables

Create `.env`:
```env
DATABASE_URL=postgresql://user:pass@localhost/photo_proof
SECRET_KEY=your-secret-key
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
ENVIRONMENT=development
CORS_ORIGINS=http://localhost:3001,http://localhost:5173
```

## Database Setup

### PostgreSQL (recommended)
```bash
# Run the setup script
../../../scripts/setup-database.sh
```

### SQLite (quick start)
```env
DATABASE_URL=sqlite:///./photo_proof.db
```

## Running Tests

```bash
pytest
pytest --cov=app  # with coverage
```

## Project Structure

```
app/
├── api/           # API routes
├── core/          # Config & security
├── db/            # Database models
├── routers/       # Route handlers
├── schemas/       # Pydantic models
├── services/      # Business logic
└── main.py        # App entry point
```

## Port

Default: **8000**
