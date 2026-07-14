# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Quick Start

```bash
flutter clean
flutter pub get
flutter run
```

Build artifacts:
- Android APK: `flutter build apk --release`
- Android App Bundle: `flutter build appbundle --release`
- iOS: `flutter run -d ios` (requires Mac + Xcode)
- Web: `flutter run -d chrome`

## GitHub Actions

**Automated APK builds via GitHub Actions.**

### Development Builds (Every Push)

Pushes to `master` automatically trigger APK build:
1. Go to Actions tab: https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/actions
2. Click latest "Build Android APK" workflow run
3. Wait for "Build" job to complete (~20 minutes first run)
4. Download "katariya-jewellery-release" artifact
5. Install: `adb install path/to/apk`

Artifacts expire after 30 days.

### Release Builds (Version Tags)

Create a release by pushing a version tag:

```bash
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions automatically:
1. Builds APK (same as development build)
2. Creates GitHub Release with APK attached
3. Makes release visible at: https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/releases

Release artifacts do not expire and are permanent.

**Naming convention:** Use semantic versioning (v1.0.0, v1.1.0, v2.0.0-beta)

### Troubleshooting

- **Build fails:** Click workflow run → click "Build" job → scroll to failed step → view logs for error
- **Artifact missing:** Check if APK build step succeeded; if failed, fix build errors
- **Release not created:** Verify tag matches pattern `v*` (e.g., v1.0.0); tags like release-1.0 won't trigger release job

## Architecture

**State Management:** `ShopController` (InheritedNotifier + ChangeNotifier)
- Accessed via `ShopScope.of(context)` from any widget
- Manages cart, wishlist, orders (in-memory)
- Call `.notifyListeners()` after mutations

**Feature Structure:**
```
lib/
├── features/          # Screen containers (auth, home, cart, catalog, account, pos)
├── state/             # ShopController + ShopScope (InheritedWidget wrapper)
├── models/            # Product, CartLine, OrderRecord
├── widgets/           # Shared: BrandLogo, ProductCard, SectionTitle
├── core/              # AppAssets, Formatters
├── data/              # demo_catalog.dart (in-memory mock)
└── app/               # JewelleryApp entry, AppTheme (Material 3)
```

**Design System:** `AppTheme` + `AppColors`
- Luxury palette: black (`0xFF0B0A08`), gold (`0xFFD6A93A`), cream (`0xFFFFF8E8`)
- Material 3 + custom input/button themes
- Seed-based color scheme from gold

## Backend Integration Points

When connecting production APIs:
- `lib/data/demo_catalog.dart` → Replace with product repository/API
- `lib/state/shop_controller.dart` → Inject repositories for cart, wishlist, orders persistence
- `lib/features/auth/login_screen.dart` → Connect auth API, token storage
- `lib/features/cart/checkout_screen.dart` → Payment gateway + order API
- `lib/features/pos/quick_bill_screen.dart` → Barcode, inventory, invoice APIs
- `lib/features/pos/pos_dashboard_screen.dart` → Metal rates, sales dashboard APIs

## Key Dependencies

Only standard Flutter packages:
- `flutter` (Material + Cupertino)
- `cupertino_icons` (iOS-style icons)

No external packages (Provider, GetX, Firebase, FlutterFlow). Intentional: enables lightweight native feel and avoids lock-in.

## Identifiers

- Bundle ID: `com.billspheretech.katariyajewellery`
- Android app label: `Katariya Jewellery`

Change before publishing if client requires different Play Store/App Store identity.

## Demo Credentials

Login fields pre-filled. Tap **LOGIN** or **CONTINUE AS DEMO**.
