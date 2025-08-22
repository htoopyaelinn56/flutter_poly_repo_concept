import 'package:discount_coupon_ui_module/discount_coupon_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscountCouponApplyWidget extends ConsumerStatefulWidget {
  const DiscountCouponApplyWidget({super.key, required this.onCouponApplied});

  final void Function(double) onCouponApplied;

  @override
  ConsumerState<DiscountCouponApplyWidget> createState() =>
      _DiscountCouponApplyWidgetState();
}

class _DiscountCouponApplyWidgetState
    extends ConsumerState<DiscountCouponApplyWidget> {
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(discountCouponStateProvider, (_, state) {
      state.whenOrNull(
        data: (data) {
          if (data != null) {
            widget.onCouponApplied(data);
          }
        },
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error applying coupon: $error')),
          );
        },
      );
    });
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _couponController,
            decoration: const InputDecoration(
              labelText: 'Enter discount coupon',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        IconButton(
          onPressed: () async {
            ref
                .read(discountCouponStateProvider.notifier)
                .applyCoupon(_couponController.text);
          },
          icon: ref.watch(discountCouponStateProvider).isLoading
              ? CircularProgressIndicator()
              : Icon(Icons.check),
        ),
      ],
    );
  }
}
