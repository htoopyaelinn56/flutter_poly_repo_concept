import 'package:feature_config_module/feature_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_made_ui/ready_made_ui.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        // override feature flags
        featureConfigProvider.overrideWithValue(
          FeatureConfig(addToCartEnabled: true, discountCouponsEnabled: false),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Home(withAddToCartFeature: true));
  }
}
