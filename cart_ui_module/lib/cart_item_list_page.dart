import 'package:cart_ui_module/cart_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_ui_module/to_checkout_page_button.dart';

class CartItemListPage extends ConsumerStatefulWidget {
  const CartItemListPage({super.key});

  @override
  ConsumerState<CartItemListPage> createState() => _CartItemListPageState();
}

class _CartItemListPageState extends ConsumerState<CartItemListPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final addToCartItems = ref.watch(cartStateProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Cart Items')),
      floatingActionButton: ToCheckoutPageButton(
        items: addToCartItems,
        onOrderCompleted: (state) {
          if (state) {
            ref.read(cartStateProvider.notifier).clearCart();
          }
        },
      ),
      body: addToCartItems.isEmpty
          ? Center(
              child: Text(
                'No items in the cart',
                style: TextStyle(color: theme.primaryColor, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: addToCartItems.length,
              itemBuilder: (context, index) {
                final item = addToCartItems[index];
                return ListTile(
                  leading: Text(
                    '${item.quantity}x',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  title: Text(item.product.name),
                  subtitle: Text('Price: \$${item.product.price}'),
                  trailing: SizedBox(
                    width: 100,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: theme.colorScheme.error,
                          ),
                          onPressed: () {
                            ref
                                .read(cartStateProvider.notifier)
                                .decreaseQuantity(item.product);
                          },
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: theme.primaryColor,
                          ),
                          onPressed: () {
                            ref
                                .read(cartStateProvider.notifier)
                                .increaseQuantity(item.product);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
