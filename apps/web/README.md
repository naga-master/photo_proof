# Photo Proof Web App

React-based client portal for photographers and their clients.

## Tech Stack

- **React 19** with TypeScript
- **Vite** for build tooling
- **TailwindCSS 4** for styling
- **Zustand** for state management
- **React Query** for data fetching
- **React Router** for navigation

## Features

- Gallery viewing with optimized image loading
- Photo selection and favorites
- Contract viewing and digital signing
- Shopping cart and checkout
- Photo downloads (individual and batch)
- Real-time comments on photos
- Responsive design for all devices

## Quick Start

```bash
# Install dependencies
./scripts/install.sh

# Start development server
./scripts/run.sh
```

Or manually:
```bash
npm install
npm run dev -- --host 0.0.0.0 --port 3001
```

## Development

```bash
# Run development server
npm run dev

# Build for production
npm run build

# Run tests
npm test

# Run tests with coverage
npm run test:coverage
```

## Environment Variables

Create `.env.local`:
```env
VITE_API_URL=http://localhost:8000
```

Leave `VITE_API_URL` empty to use the Vite proxy (recommended for development).

## Project Structure

```
src/
├── components/     # UI components
├── contexts/       # React contexts
├── services/       # API services
├── stores/         # Zustand stores
├── lib/            # Utilities & helpers
└── types/          # TypeScript types
```

## Port

Default: **3001**
