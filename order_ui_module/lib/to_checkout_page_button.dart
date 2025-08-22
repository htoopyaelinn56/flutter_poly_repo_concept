import 'package:flutter/material.dart';
import 'package:order_domain_module/order_domain_module.dart';
import 'package:order_ui_module/checkout_page.dart';

class ToCheckoutPageButton extends StatelessWidget {
  const ToCheckoutPageButton({
    super.key,
    required this.items,
    required this.onOrderCompleted,
  });

  final List<CartItem> items;
  final void Function(bool) onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      tooltip: 'Checkout',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return CheckoutPage(
                items: items,
                onOrderComplete: onOrderCompleted,
              );
            },
          ),
        ); // Navigate to the checkout page with the cart items
      },
      icon: Icon(Icons.shopping_cart_checkout, color: theme.primaryColor),
    );
  }
}
