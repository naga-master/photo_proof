# Photo Proof Mobile App

React Native/Expo app for iOS and Android.

## Tech Stack

- **React Native** with Expo SDK 51
- **Expo Router** for navigation
- **TypeScript**
- **React Query** for data fetching
- **Zustand** for state management
- **Expo Camera** for photo capture

## Features

- Gallery browsing
- Photo viewing with gestures
- Selection and favorites
- Push notifications
- Offline support
- Camera integration
- Contract signing

## Quick Start

```bash
# Install dependencies
./scripts/install.sh

# Start Expo
./scripts/run.sh
```

Or manually:
```bash
npm install
npx expo start
```

## Running on Devices

### iOS Simulator (Mac only)
```bash
npm run ios
```

### Android Emulator
```bash
npm run android
```

### Physical Device
1. Install **Expo Go** from App Store / Play Store
2. Run `npx expo start`
3. Scan the QR code

### Web Browser
```bash
npm run web
```

## Building for Production

```bash
# iOS
eas build --platform ios

# Android
eas build --platform android
```

## Environment Configuration

Edit `app.json` for app settings, or create `app.config.js` for dynamic config.

## Project Structure

```
├── app/           # Expo Router screens
├── src/
│   ├── components/  # UI components
│   ├── hooks/       # Custom hooks
│   ├── services/    # API services
│   ├── stores/      # Zustand stores
│   └── theme/       # Theme config
├── assets/        # Images, fonts
└── ios/           # iOS native code
```

## Port

Expo Dev Server: **8081**
