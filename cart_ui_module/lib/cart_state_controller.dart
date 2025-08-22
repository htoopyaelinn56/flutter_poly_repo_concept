import 'package:cart_domain_module/cart_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cart_domain_module/cart_domain_module.dart';

class CartStateController extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return [];
  }

  void _addItem(Product product) {
    final item = CartItem(product: product, quantity: 1);
    state = [...state, item];
  }

  void increaseQuantity(Product product) {
    final existingItemIndex = state.indexWhere(
      (item) => item.product.name == product.name,
    );
    if (existingItemIndex != -1) {
      // If the item already exists, increase its quantity
      final existingItem = state[existingItemIndex];
      state[existingItemIndex] = existingItem.copyWith(quantity: existingItem.quantity + 1);
      state = [...state];
    } else {
      // If the item does not exist, add it to the cart
      _addItem(product);
    }
  }

  void decreaseQuantity(Product product) {
    final index = state.indexWhere((item) => item.product.name == product.name);
    if (index != -1) {
      final item = state[index];
      if (item.quantity > 1) {
        // If quantity is more than 1, decrease it
        state[index] = item.copyWith(quantity: item.quantity - 1);
      } else {
        // If quantity is 1, remove the item from the cart
        state.removeAt(index);
      }
      state = [...state]; // Trigger state update
    }
  }

  void clearCart() {
    state = [];
  }
}

final cartStateProvider = NotifierProvider<CartStateController, List<CartItem>>(
  CartStateController.new,
);
