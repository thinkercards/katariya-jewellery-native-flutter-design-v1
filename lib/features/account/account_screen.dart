import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../state/shop_controller.dart';
import '../auth/login_screen.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('My Account', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 33,
                  backgroundColor: AppColors.gold,
                  child: Text('DC', style: TextStyle(color: AppColors.black, fontSize: 20, fontWeight: FontWeight.w900)),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Demo Customer', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                      SizedBox(height: 4),
                      Text('+91 98765 43210', style: TextStyle(color: Color(0xFFCCC3B2))),
                      SizedBox(height: 8),
                      Text('GOLD MEMBER', style: TextStyle(color: AppColors.gold, fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
                Icon(Icons.edit_outlined, color: Colors.white),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(child: _AccountMetric(value: '${controller.orders.length}', label: 'Orders')),
              const SizedBox(width: 10),
              Expanded(child: _AccountMetric(value: '${controller.wishlistIds.length}', label: 'Wishlist')),
              const SizedBox(width: 10),
              const Expanded(child: _AccountMetric(value: '120', label: 'Points')),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Column(
              children: [
                _MenuTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'My Orders',
                  subtitle: 'Track and review your purchases',
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen())),
                ),
                const Divider(height: 1, indent: 64),
                _MenuTile(
                  icon: Icons.favorite_border,
                  title: 'My Wishlist',
                  subtitle: 'Saved jewellery items',
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WishlistScreen())),
                ),
                const Divider(height: 1, indent: 64),
                const _MenuTile(icon: Icons.location_on_outlined, title: 'Saved Addresses', subtitle: 'Manage delivery locations'),
                const Divider(height: 1, indent: 64),
                const _MenuTile(icon: Icons.card_giftcard_outlined, title: 'Coupons & Rewards', subtitle: 'Offers and loyalty benefits'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Card(
            child: Column(
              children: [
                _MenuTile(icon: Icons.support_agent_outlined, title: 'Help & Support', subtitle: 'FAQs, call and WhatsApp support'),
                Divider(height: 1, indent: 64),
                _MenuTile(icon: Icons.info_outline, title: 'About Katariya', subtitle: 'Version 1.0.0'),
                Divider(height: 1, indent: 64),
                _MenuTile(icon: Icons.privacy_tip_outlined, title: 'Privacy & Terms', subtitle: 'Policies and conditions'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (_) => false,
            ),
            icon: const Icon(Icons.logout, color: AppColors.danger),
            label: const Text('LOG OUT', style: TextStyle(color: AppColors.danger)),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52), side: const BorderSide(color: AppColors.danger)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _AccountMetric extends StatelessWidget {
  const _AccountMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.deepGold)),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.title, required this.subtitle, this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap ?? () {},
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: AppColors.deepGold),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
