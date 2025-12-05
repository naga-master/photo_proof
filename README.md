# Photo Proof

A complete photography studio management platform with web app, mobile app, API backend, and admin panel.

## Architecture

```
photo-proof/
├── apps/
│   ├── web/          # React/Vite client portal
│   ├── api/          # FastAPI backend
│   ├── admin/        # Flask admin panel
│   └── mobile/       # React Native/Expo app
├── scripts/          # Installation & orchestration
└── docs/             # Documentation
```

## Quick Start

### Prerequisites

- **Node.js** 18+ and npm
- **Python** 3.11+
- **PostgreSQL** 14+

### One-Click Setup

**Mac/Linux:**
```bash
./scripts/install-all.sh
./scripts/run-all.sh
```

**Windows (PowerShell):**
```powershell
.\scripts\install-all.ps1
.\scripts\run-all.ps1
```

**Windows (Command Prompt):**
```cmd
scripts\install-all.bat
scripts\run-all.bat
```

## Manual Setup

If you prefer to set up each app individually:

### 1. Database Setup
```bash
./scripts/setup-database.sh
```

### 2. API Backend
```bash
cd apps/api
./scripts/install.sh
./scripts/run.sh
```

### 3. Web App
```bash
cd apps/web
./scripts/install.sh
./scripts/run.sh
```

### 4. Admin Panel
```bash
cd apps/admin
./scripts/install.sh
./scripts/run.sh
```

### 5. Mobile App
```bash
cd apps/mobile
./scripts/install.sh
./scripts/run.sh
```

## Services & Ports

| Service | Port | URL |
|---------|------|-----|
| Web App | 3001 | http://localhost:3001 |
| API | 8000 | http://localhost:8000 |
| API Docs | 8000 | http://localhost:8000/docs |
| Admin | 5000 | http://localhost:5000 |
| Mobile (Expo) | 8081 | exp://localhost:8081 |

## Apps Overview

### Web App (`apps/web/`)
React-based client portal for photographers and their clients.
- Gallery viewing and photo selection
- Contract signing
- Photo downloads
- [Full documentation](./apps/web/README.md)

### API (`apps/api/`)
FastAPI backend providing RESTful APIs.
- Authentication (JWT)
- Photo management
- Client management
- [Full documentation](./apps/api/README.md)

### Admin Panel (`apps/admin/`)
Flask-based administration interface.
- User management
- System configuration
- Analytics
- [Full documentation](./apps/admin/README.md)

### Mobile App (`apps/mobile/`)
React Native/Expo app for iOS and Android.
- Photo viewing
- Push notifications
- Offline support
- [Full documentation](./apps/mobile/README.md)

## Development

### Running Tests
```bash
# All apps
./scripts/test-all.sh

# Individual apps
cd apps/api && pytest
cd apps/web && npm test
```

### Environment Variables

Each app has its own `.env.example` file. Copy and configure:
```bash
cp apps/api/.env.example apps/api/.env
cp apps/web/.env.example apps/web/.env.local
```

## Stopping Services

```bash
./scripts/stop-all.sh
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
