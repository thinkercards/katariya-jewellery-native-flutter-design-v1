import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/formatters.dart';
import '../../state/shop_controller.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(text: 'Demo Customer');
  final _mobile = TextEditingController(text: '9876543210');
  final _address = TextEditingController(text: 'Main Road, Kochi, Kerala');
  String _payment = 'UPI';
  bool _placing = false;

  @override
  void dispose() {
    _name.dispose();
    _mobile.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    final controller = ShopScope.of(context);
    if (controller.cart.isEmpty) return;
    setState(() => _placing = true);
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    final order = controller.placeOrder(_payment);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => OrderSuccessScreen(order: order)),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = ShopScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _StepHeader(number: '1', title: 'Delivery details'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _name,
                      decoration: const InputDecoration(labelText: 'Customer name', prefixIcon: Icon(Icons.person_outline)),
                      validator: (value) => value == null || value.trim().isEmpty ? 'Enter customer name' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _mobile,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Mobile number', prefixIcon: Icon(Icons.phone_outlined)),
                      validator: (value) => value == null || value.trim().length < 10 ? 'Enter a valid mobile number' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _address,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Delivery address', prefixIcon: Icon(Icons.location_on_outlined)),
                      validator: (value) => value == null || value.trim().length < 8 ? 'Enter the complete address' : null,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            const _StepHeader(number: '2', title: 'Payment method'),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  _PaymentTile(value: 'UPI', title: 'UPI', subtitle: 'Google Pay, PhonePe, Paytm', icon: Icons.qr_code_2),
                  const Divider(height: 1),
                  _PaymentTile(value: 'Card', title: 'Credit / Debit Card', subtitle: 'Visa, Mastercard and RuPay', icon: Icons.credit_card),
                  const Divider(height: 1),
                  _PaymentTile(value: 'Cash on Delivery', title: 'Cash on Delivery', subtitle: 'Pay when your order arrives', icon: Icons.payments_outlined),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const _StepHeader(number: '3', title: 'Order summary'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ...controller.cart.map(
                      (line) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(child: Text('${line.quantity} × ${line.product.name}', maxLines: 1, overflow: TextOverflow.ellipsis)),
                            const SizedBox(width: 10),
                            Text(money(line.total), style: const TextStyle(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        const Expanded(child: Text('Payable total', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900))),
                        Text(money(controller.total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.deepGold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _placing ? null : _placeOrder,
              icon: _placing
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.lock_outline),
              label: Text(_placing ? 'PLACING ORDER...' : 'PLACE ORDER • ${money(controller.total)}'),
            ),
            const SizedBox(height: 14),
            const Text(
              'This demo checkout stores the order in application memory. Connect your payment gateway and backend API before production release.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.muted, height: 1.45),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _PaymentTile({required String value, required String title, required String subtitle, required IconData icon}) {
    return RadioListTile<String>(
      value: value,
      groupValue: _payment,
      onChanged: (value) => setState(() => _payment = value!),
      secondary: Icon(icon, color: AppColors.deepGold),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.number, required this.title});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: AppColors.black,
          child: Text(number, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      ],
    );
  }
}
