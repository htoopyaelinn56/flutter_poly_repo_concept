import 'package:cart_domain_module/cart_domain_module.dart';
import 'package:cart_ui_module/cart_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer(
      builder: (context, ref, _) {
        return IconButton(
          tooltip: 'Add to Cart',
          onPressed: () {
            ref.read(cartStateProvider.notifier).increaseQuantity(product);
          },
          icon: Icon(
            Icons.add_shopping_cart_rounded,
            color: theme.primaryColor,
          ),
        );
      },
    );
  }
}
