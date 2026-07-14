# FlutterFlow to Native Flutter Migration Notes

## Removed

- `lib/flutter_flow/`
- generated page and component model classes
- generated FlutterFlow widgets and utility extensions
- GoRouter generated route configuration
- Provider package dependency
- temporary Firebase Storage design URLs
- unused generated dependencies

## New structure

```text
lib/
  app/            application root and theme
  core/           assets and formatters
  data/           demo catalogue data
  models/         plain Dart domain models
  state/          application state and scope
  widgets/        reusable native Flutter widgets
  features/
    auth/
    home/
    catalog/
    cart/
    account/
    pos/
```

## Recommended next phase

1. Confirm the new UI and navigation.
2. Define RetailBoom API endpoints and authentication.
3. Connect product, stock, category and customer masters.
4. Add jewellery calculations: purity, gross/net weight, stone weight, wastage and making charges.
5. Add GST, split payments, invoice save and printing.
6. Add offline sync only after the API flow is stable.
