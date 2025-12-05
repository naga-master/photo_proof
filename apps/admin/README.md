# Photo Proof Admin Panel

Flask-based administration interface for managing the Photo Proof platform.

## Tech Stack

- **Flask 3.0** with Python
- **SQLAlchemy** ORM
- **Jinja2** templates
- **Bootstrap** for UI

## Features

- User management
- Studio oversight
- System configuration
- Analytics dashboard
- Database management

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
python app.py
```

## Environment Variables

Create `.env`:
```env
DATABASE_URL=postgresql://user:pass@localhost/photo_proof
SECRET_KEY=admin-secret-key
FLASK_ENV=development
```

## Project Structure

```
├── app.py          # Main application
├── config.py       # Configuration
├── database.py     # Database connection
├── auth.py         # Authentication
├── templates/      # Jinja2 templates
└── static/         # CSS, JS, images
```

## Port

Default: **5000**
