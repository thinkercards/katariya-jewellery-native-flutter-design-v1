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
