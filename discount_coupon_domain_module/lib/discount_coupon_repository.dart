import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscountCouponRepository {
  Future<double?> checkCoupon(String couponCode) async {
    // Simulate a network call to check the coupon code
    await Future.delayed(const Duration(seconds: 1));
    return 500;
  }
}

final discountCouponRepositoryProvider = Provider<DiscountCouponRepository>(
  (ref) => DiscountCouponRepository(),
);