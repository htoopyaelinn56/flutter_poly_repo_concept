import 'package:discount_coupon_domain_module/discount_coupon_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscountCouponStateController extends AsyncNotifier<double?> {
  @override
  Future<double?> build() async {
    return null; // Initial state, no discount applied
  }

  void applyCoupon(String couponCode) async {
    final discountRepository = ref.read(discountCouponRepositoryProvider);
    state = const AsyncLoading();
    try {
      final discount = await discountRepository.checkCoupon(couponCode);
      state = AsyncData(discount);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

final discountCouponStateProvider =
    AsyncNotifierProvider<DiscountCouponStateController, double?>(
  DiscountCouponStateController.new,
);