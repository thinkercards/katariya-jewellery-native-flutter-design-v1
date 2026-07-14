import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../models/product.dart';
import '../../state/shop_controller.dart';
import '../cart/checkout_screen.dart';

class QuickBillScreen extends StatefulWidget {
  const QuickBillScreen({super.key});

  @override
  State<QuickBillScreen> createState() => _QuickBillScreenState();
}

class _QuickBillScreenState extends State<QuickBillScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    final query = _search.text.trim().toLowerCase();
    final products = controller.products.where((product) {
      return query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.id.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
    }).toList();
    final wide = MediaQuery.sizeOf(context).width >= 880;

    final catalogue = Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: TextField(
            controller: _search,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Scan barcode or search product',
              prefixIcon: Icon(Icons.qr_code_scanner),
              suffixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            itemCount: products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: wide ? 3 : 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: wide ? 1.1 : .9,
            ),
            itemBuilder: (context, index) => _BillingProductCard(product: products[index]),
          ),
        ),
      ],
    );

    final bill = _BillPanel(controller: controller);

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quick Billing', style: TextStyle(fontWeight: FontWeight.w900)),
            Text('New counter sale', style: TextStyle(fontSize: 11, color: AppColors.gold)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.person_add_alt, color: Colors.white),
            label: const Text('Customer', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: wide
          ? Row(
              children: [
                Expanded(flex: 7, child: catalogue),
                Container(width: 370, decoration: const BoxDecoration(border: Border(left: BorderSide(color: Color(0xFFE4DAC6)))), child: bill),
              ],
            )
          : Stack(
              children: [
                catalogue,
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: FilledButton.icon(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      builder: (_) => SizedBox(height: MediaQuery.sizeOf(context).height * .78, child: bill),
                    ),
                    icon: const Icon(Icons.receipt_long),
                    label: Text('${controller.cartCount} ITEMS • ${money(controller.total)}'),
                  ),
                ),
              ],
            ),
    );
  }
}

class _BillingProductCard extends StatelessWidget {
  const _BillingProductCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => controller.addToCart(product),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Image.asset(product.image, width: double.infinity, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(child: Text(money(product.price), style: const TextStyle(color: AppColors.deepGold, fontWeight: FontWeight.w900))),
                      const Icon(Icons.add_circle, color: AppColors.deepGold),
                    ],
                  ),
                  Text('${product.stock} in stock • ${product.id}', style: const TextStyle(fontSize: 9, color: AppColors.muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BillPanel extends StatelessWidget {
  const _BillPanel({required this.controller});

  final ShopController controller;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.receipt_long_outlined, color: AppColors.deepGold),
                SizedBox(width: 9),
                Text('Current Bill', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: controller.cart.isEmpty
                ? const Center(child: Text('Scan or tap a product to begin billing.', textAlign: TextAlign.center))
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: controller.cart.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final line = controller.cart[index];
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(line.product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
                                Text('${money(line.product.price)} × ${line.quantity}', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                              ],
                            ),
                          ),
                          IconButton(onPressed: () => controller.decrement(line.product), icon: const Icon(Icons.remove_circle_outline, size: 20)),
                          Text('${line.quantity}', style: const TextStyle(fontWeight: FontWeight.w900)),
                          IconButton(onPressed: () => controller.increment(line.product), icon: const Icon(Icons.add_circle_outline, size: 20)),
                          SizedBox(width: 66, child: Text(money(line.total), textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w900))),
                        ],
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: AppColors.cream, border: Border(top: BorderSide(color: Color(0xFFE4DAC6)))),
            child: Column(
              children: [
                _BillRow(label: 'Subtotal', value: money(controller.subtotal)),
                const _BillRow(label: 'Discount', value: '₹0'),
                const _BillRow(label: 'Tax', value: 'Included'),
                const Divider(height: 22),
                _BillRow(label: 'Grand Total', value: money(controller.total), bold: true),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: controller.cart.isEmpty
                      ? null
                      : () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CheckoutScreen())),
                  icon: const Icon(Icons.payments_outlined),
                  label: const Text('PAY & COMPLETE BILL'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  const _BillRow({required this.label, required this.value, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w500))),
          Text(value, style: TextStyle(fontSize: bold ? 19 : 14, fontWeight: bold ? FontWeight.w900 : FontWeight.w700)),
        ],
      ),
    );
  }
}
