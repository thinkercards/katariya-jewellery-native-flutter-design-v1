import 'package:flutter/material.dart';

import '../core/app_assets.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.height = 54, this.showName = true});

  final double height;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(AppAssets.logo, width: height, height: height, fit: BoxFit.cover),
        ),
        if (showName) ...[
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'KATARIYA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.3,
                ),
              ),
              Text(
                'JEWELLERY',
                style: TextStyle(color: Color(0xFFD6A93A), fontSize: 10, letterSpacing: 2),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
