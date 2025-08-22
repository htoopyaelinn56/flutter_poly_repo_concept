import 'package:cart_domain_module/cart_item.dart';

class OrderPayload {
  final List<CartItem> items;
  final double? discount;

  OrderPayload({required this.items, required this.discount});
}