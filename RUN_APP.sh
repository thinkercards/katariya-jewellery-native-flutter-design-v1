#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
flutter doctor
flutter clean
flutter pub get
flutter run
