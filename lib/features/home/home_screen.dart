import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../state/shop_controller.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_title.dart';
import '../account/wishlist_screen.dart';
import '../catalog/categories_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    final featured = controller.products.where((p) => p.featured).toList();
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1100 ? 4 : width >= 700 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const BrandLogo(height: 42),
        actions: [
          IconButton(
            tooltip: 'Wishlist',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WishlistScreen())),
            icon: Badge(
              isLabelVisible: controller.wishlistIds.isNotEmpty,
              label: Text('${controller.wishlistIds.length}'),
              child: const Icon(Icons.favorite_border),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            sliver: SliverToBoxAdapter(
              child: TextField(
                readOnly: true,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen(showBack: true))),
                decoration: const InputDecoration(
                  hintText: 'Search jewellery, category or product code',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Icon(Icons.tune),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Container(
                constraints: const BoxConstraints(minHeight: 225),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: const [BoxShadow(color: Color(0x26000000), blurRadius: 20, offset: Offset(0, 10))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('FESTIVE COLLECTION', style: TextStyle(color: AppColors.gold, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 10),
                          const Text(
                            'Elegance made\nfor every moment',
                            style: TextStyle(color: Colors.white, fontSize: 29, height: 1.1, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 14),
                          Text('New arrivals from ${money(649)}', style: TextStyle(color: Colors.white.withOpacity(.72))),
                          const SizedBox(height: 18),
                          FilledButton.tonal(
                            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen(showBack: true))),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.gold, foregroundColor: AppColors.black),
                            child: const Text('EXPLORE NOW'),
                          ),
                        ],
                      ),
                    ),
                    if (width >= 390)
                      Expanded(
                        flex: 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(controller.products.first.image, height: 190, fit: BoxFit.cover),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(title: 'Shop by category', subtitle: 'Find the perfect style for every occasion'),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 92,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _CategoryChip(icon: Icons.diamond_outlined, label: 'Necklaces'),
                        _CategoryChip(icon: Icons.circle_outlined, label: 'Rings'),
                        _CategoryChip(icon: Icons.blur_circular, label: 'Earrings'),
                        _CategoryChip(icon: Icons.join_full, label: 'Bangles'),
                        _CategoryChip(icon: Icons.auto_awesome, label: 'Pendants'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            sliver: SliverToBoxAdapter(
              child: SectionTitle(
                title: 'Trending now',
                subtitle: 'Most loved pieces from our collection',
                action: TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoriesScreen(showBack: true))),
                  child: const Text('View all'),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            sliver: SliverGrid.builder(
              itemCount: featured.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: width < 400 ? .66 : .73,
              ),
              itemBuilder: (context, index) => ProductCard(product: featured[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.deepGold),
          ),
          const SizedBox(height: 7),
          Text(label, maxLines: 1, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
