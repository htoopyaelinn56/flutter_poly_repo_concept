import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'order_payload.dart';

class OrderRepository {
  Future<bool> makeOrder(OrderPayload payload) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(),
);
