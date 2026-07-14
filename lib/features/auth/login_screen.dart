import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../../core/app_assets.dart';
import '../../widgets/brand_logo.dart';
import '../home/main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController(text: '9876543210');
  final _passwordController = TextEditingController(text: '1234');
  bool _obscure = true;

  @override
  void dispose() {
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 760;
            return Row(
              children: [
                if (wide)
                  Expanded(
                    child: Container(
                      color: AppColors.black,
                      padding: const EdgeInsets.all(48),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const BrandLogo(height: 66),
                          const Spacer(),
                          const Text(
                            'Shine every moment.\nSell with confidence.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 44,
                              height: 1.12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'A clean jewellery shopping and point-of-sale experience, rebuilt in native Flutter.',
                            style: TextStyle(color: Colors.white.withOpacity(.7), fontSize: 16, height: 1.5),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 24, vertical: 32),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (!wide)
                              Container(
                                height: 184,
                                margin: const EdgeInsets.only(bottom: 28),
                                decoration: BoxDecoration(
                                  color: AppColors.black,
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Opacity(
                                      opacity: .24,
                                      child: Image.asset(AppAssets.necklaceSet, fit: BoxFit.cover, width: double.infinity),
                                    ),
                                    const BrandLogo(height: 76),
                                  ],
                                ),
                              ),
                            Text(
                              'Welcome back',
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 8),
                            const Text('Login to continue to Katariya Jewellery.'),
                            const SizedBox(height: 30),
                            TextFormField(
                              controller: _mobileController,
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(
                                labelText: 'Mobile number',
                                prefixIcon: Icon(Icons.phone_outlined),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().length < 10) return 'Enter a valid mobile number';
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscure,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(() => _obscure = !_obscure),
                                  icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                                ),
                              ),
                              validator: (value) => value == null || value.length < 4 ? 'Enter at least 4 characters' : null,
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(onPressed: () {}, child: const Text('Forgot password?')),
                            ),
                            const SizedBox(height: 8),
                            FilledButton.icon(
                              onPressed: _login,
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text('LOGIN'),
                            ),
                            const SizedBox(height: 18),
                            OutlinedButton.icon(
                              onPressed: _login,
                              icon: const Icon(Icons.storefront_outlined),
                              label: const Text('CONTINUE AS DEMO'),
                              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                            ),
                            const SizedBox(height: 28),
                            const Text(
                              'Demo credentials are already filled. Replace this screen with your API authentication when the backend is connected.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 12, color: AppColors.muted, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
