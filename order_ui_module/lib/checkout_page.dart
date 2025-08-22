import 'package:discount_coupon_ui_module/discount_coupon_apply_widget.dart';
import 'package:feature_config_module/feature_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_domain_module/order_domain_module.dart';

import 'order_state_controller.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({
    super.key,
    required this.items,
    required this.onOrderComplete,
  });

  final List<CartItem> items;
  final void Function(bool) onOrderComplete;

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  double? _discountAmount;

  @override
  Widget build(BuildContext context) {
    ref.listen(orderStateProvider, (_, state) {
      state.whenOrNull(
        data: (state) {
          if (state != true) return;
          widget.onOrderComplete(true);
          Navigator.pop(context);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Order completed successfully!')),
          );
        },
        error: (e, st) {
          widget.onOrderComplete(false);
          Navigator.pop(context);
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Order failed: $e')));
        },
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemBuilder: (_, index) {
                  final item = widget.items[index];
                  return ListTile(
                    leading: Text(
                      '${item.quantity}x',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                    title: Text(item.product.name),
                    subtitle: Text('Price: \$${item.product.price}'),
                  );
                },
                itemCount: widget.items.length,
              ),
            ),
            if (ref.watch(featureConfigProvider).discountCouponsEnabled)
              DiscountCouponApplyWidget(
                onCouponApplied: (discountAmount) {
                  _discountAmount = discountAmount;
                  setState(() {});
                },
              ),
            Divider(),
            if (_discountAmount != null)
              Text(
                'Discount Amount : ${(_discountAmount ?? 0).toStringAsFixed(2)}',
              ),
            Text(
              'Total: \$${(widget.items.fold(0.0, (total, item) => total + item.product.price * item.quantity) - (_discountAmount ?? 0)).toStringAsFixed(2)}',
            ),
            Divider(),
            ElevatedButton(
              onPressed: ref.watch(orderStateProvider).isLoading
                  ? null
                  : () async {
                      final orderPayload = OrderPayload(
                        items: widget.items,
                        discount: _discountAmount,
                      );
                      ref
                          .read(orderStateProvider.notifier)
                          .makeOrder(orderPayload);
                    },
              child: const Text('Complete Checkout'),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
