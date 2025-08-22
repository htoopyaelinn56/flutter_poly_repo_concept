import 'package:cart_ui_module/cart_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart_item_list_page.dart';

class CartItemButton extends StatelessWidget {
  const CartItemButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const CartItemListPage();
            },
          ),
        );
      },
      icon: Consumer(
        builder: (context, ref, _) {
          final cartState = ref.watch(cartStateProvider);
          return Badge(
            label: Text(cartState.length.toString()),
            child: Icon(Icons.shopping_cart_outlined, color: theme.primaryColor),
          );
        }
      ),
    );
  }
}
