import 'package:flutter_riverpod/flutter_riverpod.dart';

class FeatureConfig {
  final bool addToCartEnabled;
  final bool discountCouponsEnabled;

  FeatureConfig({required this.addToCartEnabled, required this.discountCouponsEnabled});
}

final featureConfigProvider = Provider<FeatureConfig>((ref) {
  return FeatureConfig(
    addToCartEnabled: true,
    discountCouponsEnabled: false,
  );
});

