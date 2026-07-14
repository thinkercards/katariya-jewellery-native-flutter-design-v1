import 'package:flutter/material.dart';

import '../data/demo_catalog.dart';
import '../models/cart_line.dart';
import '../models/order_record.dart';
import '../models/product.dart';

class ShopController extends ChangeNotifier {
  final Map<String, CartLine> _cart = <String, CartLine>{};
  final Set<String> _wishlist = <String>{};
  final List<OrderRecord> _orders = <OrderRecord>[];

  List<Product> get products => demoProducts;
  List<CartLine> get cart => List.unmodifiable(_cart.values);
  List<OrderRecord> get orders => List.unmodifiable(_orders.reversed);
  Set<String> get wishlistIds => Set.unmodifiable(_wishlist);

  int get cartCount => _cart.values.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => _cart.values.fold(0.0, (sum, line) => sum + line.total);
  double get delivery => _cart.isEmpty || subtotal >= 1999 ? 0 : 99;
  double get total => subtotal + delivery;

  bool isWishlisted(Product product) => _wishlist.contains(product.id);

  void toggleWishlist(Product product) {
    if (!_wishlist.add(product.id)) _wishlist.remove(product.id);
    notifyListeners();
  }

  void addToCart(Product product, {int quantity = 1}) {
    final existing = _cart[product.id];
    if (existing == null) {
      _cart[product.id] = CartLine(product: product, quantity: quantity);
    } else {
      existing.quantity += quantity;
    }
    notifyListeners();
  }

  void increment(Product product) {
    addToCart(product);
  }

  void decrement(Product product) {
    final line = _cart[product.id];
    if (line == null) return;
    if (line.quantity <= 1) {
      _cart.remove(product.id);
    } else {
      line.quantity--;
    }
    notifyListeners();
  }

  void remove(Product product) {
    _cart.remove(product.id);
    notifyListeners();
  }

  OrderRecord placeOrder(String paymentMode) {
    final created = DateTime.now();
    final record = OrderRecord(
      orderNumber: 'KJ${created.millisecondsSinceEpoch.toString().substring(5)}',
      createdAt: created,
      lines: _cart.values
          .map((line) => CartLine(product: line.product, quantity: line.quantity))
          .toList(),
      total: total,
      paymentMode: paymentMode,
    );
    _orders.add(record);
    _cart.clear();
    notifyListeners();
    return record;
  }
}

class ShopScope extends InheritedNotifier<ShopController> {
  const ShopScope({
    Key? key,
    required ShopController controller,
    required Widget child,
  }) : super(key: key, notifier: controller, child: child);

  static ShopController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ShopScope>();
    assert(scope != null, 'ShopScope is missing above this context.');
    return scope!.notifier!;
  }
}
