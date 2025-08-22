import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_domain_module/order_domain_module.dart';

class OrderStateController extends AsyncNotifier<bool?> {
  @override
  Future<bool?> build() async {
    return null;
  }

  void makeOrder(OrderPayload payload) async {
    final orderRepository = ref.read(orderRepositoryProvider);
    state = const AsyncLoading();
    await orderRepository.makeOrder(payload);
    state = const AsyncData(true);
  }
}

final orderStateProvider = AsyncNotifierProvider<OrderStateController, bool?>(
  OrderStateController.new,
);
