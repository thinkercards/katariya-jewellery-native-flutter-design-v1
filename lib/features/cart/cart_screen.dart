import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../models/cart_line.dart';
import '../../state/shop_controller.dart';
import '../catalog/categories_screen.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    final content = controller.cart.isEmpty
        ? const _EmptyCart()
        : LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 850;
              final lines = ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: controller.cart.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) => _CartLineCard(line: controller.cart[index]),
              );
              final summary = _CartSummary(controller: controller);
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 7, child: lines),
                    SizedBox(width: 360, child: Padding(padding: const EdgeInsets.fromLTRB(0, 16, 16, 16), child: summary)),
                  ],
                );
              }
              return Column(
                children: [
                  Expanded(child: lines),
                  Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: summary),
                ],
              );
            },
          );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !embedded,
        title: Text('My Cart (${controller.cartCount})', style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: content,
    );
  }
}

class _CartLineCard extends StatelessWidget {
  const _CartLineCard({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(line.product.image, width: 92, height: 104, fit: BoxFit.cover),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(line.product.name, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 5),
                  Text(line.product.id, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                  const SizedBox(height: 9),
                  Text(money(line.product.price), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _QtyButton(icon: Icons.remove, onTap: () => controller.decrement(line.product)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Text('${line.quantity}', style: const TextStyle(fontWeight: FontWeight.w900)),
                      ),
                      _QtyButton(icon: Icons.add, onTap: () => controller.increment(line.product)),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(onPressed: () => controller.remove(line.product), icon: const Icon(Icons.delete_outline, color: AppColors.danger)),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(9)),
        child: Icon(icon, size: 18, color: AppColors.deepGold),
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.controller});

  final ShopController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Align(alignment: Alignment.centerLeft, child: Text('Price Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
            const SizedBox(height: 16),
            _PriceRow(label: 'Subtotal', value: money(controller.subtotal)),
            _PriceRow(label: 'Delivery', value: controller.delivery == 0 ? 'FREE' : money(controller.delivery), valueColor: AppColors.success),
            const Divider(height: 26),
            _PriceRow(label: 'Total', value: money(controller.total), bold: true),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CheckoutScreen())),
              child: const Text('PROCEED TO CHECKOUT'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.value, this.bold = false, this.valueColor});

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w500))),
          Text(value, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w700, color: valueColor)),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 72, color: AppColors.gold),
            const SizedBox(height: 18),
            const Text('Your cart is empty', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            const Text('Add something beautiful from the catalogue.', textAlign: TextAlign.center),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen(showBack: true))),
              child: const Text('BROWSE COLLECTION'),
            ),
          ],
        ),
      ),
    );
  }
}
