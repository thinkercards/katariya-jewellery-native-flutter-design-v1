import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../state/shop_controller.dart';
import 'quick_bill_screen.dart';
import 'stock_screen.dart';

class PosDashboardScreen extends StatelessWidget {
  const PosDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Jewellery POS', style: TextStyle(fontWeight: FontWeight.w900)),
            Text('Counter 1 • Store Mode', style: TextStyle(fontSize: 11, color: AppColors.gold)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          const SizedBox(width: 6),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.charcoal, Color(0xFF32250F)]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.currency_rupee, color: AppColors.gold),
                    SizedBox(width: 8),
                    Text('TODAY’S METAL RATES', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                    Spacer(),
                    Text('Updated 09:30 AM', style: TextStyle(color: Color(0xFFBEB4A1), fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 17),
                const Row(
                  children: [
                    Expanded(child: _RateTile(label: 'Gold 22K', value: '₹6,740/g', change: '+₹20')),
                    SizedBox(width: 10),
                    Expanded(child: _RateTile(label: 'Gold 18K', value: '₹5,515/g', change: '+₹16')),
                    SizedBox(width: 10),
                    Expanded(child: _RateTile(label: 'Silver', value: '₹92/g', change: '+₹1')),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('Quick Actions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width >= 700 ? 4 : 2,
            childAspectRatio: 1.55,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _ActionCard(
                icon: Icons.add_shopping_cart,
                title: 'Quick Bill',
                subtitle: 'Create a counter sale',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuickBillScreen())),
              ),
              _ActionCard(
                icon: Icons.inventory_2_outlined,
                title: 'Stock',
                subtitle: '${controller.products.fold<int>(0, (sum, product) => sum + product.stock)} pieces available',
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StockScreen())),
              ),
              _ActionCard(
                icon: Icons.people_outline,
                title: 'Customers',
                subtitle: 'Search or add customer',
                onTap: () => _showNotConnected(context, 'Customer API'),
              ),
              _ActionCard(
                icon: Icons.analytics_outlined,
                title: 'Reports',
                subtitle: 'Sales and stock reports',
                onTap: () => _showNotConnected(context, 'Reports API'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text('Today at a glance', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _MetricCard(icon: Icons.receipt_long_outlined, value: '18', label: 'Bills')),
              SizedBox(width: 10),
              Expanded(child: _MetricCard(icon: Icons.account_balance_wallet_outlined, value: '₹42.8K', label: 'Sales')),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Expanded(child: _MetricCard(icon: Icons.trending_up, value: '₹2,378', label: 'Avg. bill')),
              const SizedBox(width: 10),
              Expanded(child: _MetricCard(icon: Icons.shopping_bag_outlined, value: '${controller.cartCount}', label: 'Current cart')),
            ],
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Expanded(child: Text('Payment collection', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900))),
                      Text('TODAY', style: TextStyle(fontSize: 10, color: AppColors.deepGold, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _CollectionRow(label: 'Cash', amount: 18450, percent: .43),
                  _CollectionRow(label: 'UPI', amount: 16320, percent: .38),
                  _CollectionRow(label: 'Card', amount: 8030, percent: .19),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }

  static void _showNotConnected(BuildContext context, String module) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$module is ready for your RetailBoom backend integration.')),
    );
  }
}

class _RateTile extends StatelessWidget {
  const _RateTile({required this.label, required this.value, required this.change});

  final String label;
  final String value;
  final String change;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(color: Colors.white.withOpacity(.07), borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFFCFC5B3), fontSize: 10)),
          const SizedBox(height: 5),
          FittedBox(child: Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900))),
          const SizedBox(height: 4),
          Text(change, style: const TextStyle(color: Color(0xFF70D39B), fontSize: 10, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.icon, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(13)),
                child: Icon(icon, color: AppColors.deepGold),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 3),
                    Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: AppColors.deepGold),
            const SizedBox(width: 11),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CollectionRow extends StatelessWidget {
  const _CollectionRow({required this.label, required this.amount, required this.percent});

  final String label;
  final double amount;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(width: 45, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(value: percent, minHeight: 8, backgroundColor: AppColors.cream, color: AppColors.gold),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(width: 72, child: Text(money(amount), textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w800))),
        ],
      ),
    );
  }
}
