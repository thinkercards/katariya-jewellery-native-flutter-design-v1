import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../state/shop_controller.dart';

class StockScreen extends StatelessWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ShopScope.of(context).products;
    return Scaffold(
      appBar: AppBar(title: const Text('Stock Position')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset(product.image, width: 58, height: 58, fit: BoxFit.cover)),
              title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900)),
              subtitle: Text('${product.id} • ${money(product.price)}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${product.stock}', style: const TextStyle(fontSize: 19, color: AppColors.deepGold, fontWeight: FontWeight.w900)),
                  const Text('pieces', style: TextStyle(fontSize: 10, color: AppColors.muted)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
