import 'package:flutter/material.dart';

import '../features/auth/splash_screen.dart';
import '../state/shop_controller.dart';
import 'app_theme.dart';

class JewelleryApp extends StatefulWidget {
  const JewelleryApp({super.key});

  @override
  State<JewelleryApp> createState() => _JewelleryAppState();
}

class _JewelleryAppState extends State<JewelleryApp> {
  final ShopController _controller = ShopController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShopScope(
      controller: _controller,
      child: MaterialApp(
        title: 'Katariya Jewellery',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashScreen(),
      ),
    );
  }
}
