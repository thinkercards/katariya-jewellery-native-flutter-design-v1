# Katariya Jewellery — Native Flutter

This is a clean, hand-coded Flutter rebuild of the uploaded FlutterFlow project. The application no longer imports or depends on `flutter_flow`, generated `*_model.dart` files, Provider, GoRouter, Firebase-hosted design images, or FlutterFlow helper classes.

## Included

- Premium black, gold and cream responsive design
- Splash and login screens
- Home, catalogue and category filters
- Product details, wishlist and cart
- Checkout, order success and local order history
- Jewellery POS dashboard
- Quick billing screen
- Stock position screen
- Android, iOS and Web runners from the original project
- Local product images from the uploaded project

## Run

```bash
flutter clean
flutter pub get
flutter run
```

For Android APK:

```bash
flutter build apk --release
```

For Android App Bundle:

```bash
flutter build appbundle --release
```

## Demo login

The login fields are pre-filled. Tap **LOGIN** or **CONTINUE AS DEMO**.

## Production integration points

The current catalogue and metal rates are demo data. Replace these files when connecting RetailBoom or another backend:

- `lib/data/demo_catalog.dart` — replace with product API/repository
- `lib/state/shop_controller.dart` — move cart, wishlist and order operations to repositories/services
- `lib/features/auth/login_screen.dart` — connect login API and secure token storage
- `lib/features/pos/pos_dashboard_screen.dart` — load daily metal rates and sales dashboard data
- `lib/features/pos/quick_bill_screen.dart` — connect barcode, customer, tax, stock and invoice-save APIs
- `lib/features/cart/checkout_screen.dart` — connect payment gateway and order API

## Important

This is a native Flutter front-end starter with working in-memory flows. It does not yet include a live SQL Server connection, RetailBoom API, payment gateway, printer, barcode camera, GST engine, metal calculation engine or persistent local database. Those require the backend/API contract and business rules.

## Application identifiers

- Android/iOS bundle identifier: `com.billspheretech.katariyajewellery`
- Android app label: `Katariya Jewellery`

Change the identifier before publishing if the client requires a different Play Store or App Store identity.
