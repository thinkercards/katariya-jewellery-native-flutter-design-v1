import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../state/shop_controller.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = ShopScope.of(context).orders;
    return Scaffold(
      appBar: AppBar(title: Text('My Orders (${orders.length})')),
      body: orders.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long_outlined, size: 68, color: AppColors.gold),
                  SizedBox(height: 16),
                  Text('No orders yet', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
                  SizedBox(height: 7),
                  Text('Your completed orders will appear here.'),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('#${order.orderNumber}', style: const TextStyle(fontWeight: FontWeight.w900))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(color: const Color(0xFFE6F5EC), borderRadius: BorderRadius.circular(99)),
                              child: const Text('CONFIRMED', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.w900)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 9),
                        Text('${order.lines.length} product lines • ${order.paymentMode}', style: const TextStyle(color: AppColors.muted)),
                        const Divider(height: 24),
                        Row(
                          children: [
                            Expanded(child: Text(money(order.total), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
                            TextButton.icon(onPressed: () {}, icon: const Icon(Icons.local_shipping_outlined), label: const Text('Track order')),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
