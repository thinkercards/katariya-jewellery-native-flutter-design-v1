import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../state/shop_controller.dart';
import '../../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    final products = controller.products.where((product) => controller.wishlistIds.contains(product.id)).toList();
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1000 ? 4 : width >= 650 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(title: Text('Wishlist (${products.length})')),
      body: products.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 68, color: AppColors.gold),
                  SizedBox(height: 16),
                  Text('Nothing saved yet', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
                  SizedBox(height: 7),
                  Text('Tap the heart on a product to save it.'),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: width < 400 ? .66 : .73,
              ),
              itemBuilder: (context, index) => ProductCard(product: products[index]),
            ),
    );
  }
}
