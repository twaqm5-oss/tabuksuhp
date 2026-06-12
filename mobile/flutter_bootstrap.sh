#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter SDK is not installed. Please install Flutter first: https://flutter.dev/docs/get-started/install"
  exit 1
fi

if [ ! -d "android" ] || [ ! -d "ios" ]; then
  echo "Initializing Flutter project structure..."
  flutter create .
fi

echo "Installing dependencies..."
flutter pub get

echo "Done. You can run the app with: flutter run"
