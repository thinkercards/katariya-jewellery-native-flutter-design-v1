import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../models/product.dart';
import '../../state/shop_controller.dart';
import '../cart/cart_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    final product = widget.product;
    final wishlisted = controller.isWishlisted(product);
    final wide = MediaQuery.sizeOf(context).width >= 760;

    final image = SizedBox(
      height: wide ? 560 : 410,
      child: Container(
      color: const Color(0xFFF7F1E6),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(product.image, fit: BoxFit.cover),
          Positioned(
            top: 18,
            left: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(color: AppColors.black.withOpacity(.88), borderRadius: BorderRadius.circular(99)),
              child: Text('${product.discountPercent}% OFF', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900)),
            ),
          ),
        ],
      ),
    ),
    );

    final details = Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.category.toUpperCase(), style: const TextStyle(color: AppColors.deepGold, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(product.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: AppColors.gold, size: 20),
              const Text(' 4.8  •  124 reviews', style: TextStyle(fontWeight: FontWeight.w700)),
              const Spacer(),
              IconButton.filledTonal(
                onPressed: () => controller.toggleWishlist(product),
                icon: Icon(wishlisted ? Icons.favorite : Icons.favorite_border),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(money(product.price), style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
              const SizedBox(width: 10),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(money(product.mrp), style: const TextStyle(color: AppColors.muted, decoration: TextDecoration.lineThrough)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Inclusive of all taxes', style: TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w700)),
          const SizedBox(height: 22),
          Text(product.description, style: const TextStyle(height: 1.6, color: AppColors.muted)),
          const SizedBox(height: 22),
          _SpecificationRow(label: 'Product code', value: product.id),
          _SpecificationRow(label: 'Material', value: product.material),
          _SpecificationRow(label: 'Approx. weight', value: product.weight),
          _SpecificationRow(label: 'Available stock', value: '${product.stock} pieces'),
          const SizedBox(height: 20),
          const Text('Quantity', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE4DAC6)), borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null, icon: const Icon(Icons.remove)),
                Text('$_quantity', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                IconButton(onPressed: _quantity < product.stock ? () => setState(() => _quantity++) : null, icon: const Icon(Icons.add)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    controller.addToCart(product, quantity: _quantity);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$_quantity × ${product.name} added')));
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('ADD TO CART'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    controller.addToCart(product, quantity: _quantity);
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
                  },
                  style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                  child: const Text('BUY NOW'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const _AssuranceStrip(),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
            icon: Badge(
              isLabelVisible: controller.cartCount > 0,
              label: Text('${controller.cartCount}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: image), Expanded(child: details)])
            : Column(children: [image, details]),
      ),
    );
  }
}

class _SpecificationRow extends StatelessWidget {
  const _SpecificationRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: AppColors.muted))),
          Expanded(child: Text(value, textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }
}

class _AssuranceStrip extends StatelessWidget {
  const _AssuranceStrip();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _Assurance(icon: Icons.verified_outlined, text: 'Quality checked'),
        _Assurance(icon: Icons.local_shipping_outlined, text: 'Safe delivery'),
        _Assurance(icon: Icons.replay_outlined, text: 'Easy return'),
      ],
    );
  }
}

class _Assurance extends StatelessWidget {
  const _Assurance({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Column(
        children: [
          Icon(icon, color: AppColors.deepGold),
          const SizedBox(height: 5),
          Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
