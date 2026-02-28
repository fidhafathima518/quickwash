import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/cart_item_model.dart';
import '../models/service_model.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addItem(ServiceModel service) {
    final index =
    state.indexWhere((item) => item.service.id == service.id);

    if (index != -1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            state[i].copyWith(quantity: state[i].quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(service: service, quantity: 1)];
    }
  }

  void removeItem(ServiceModel service) {
    state = state
        .map((item) {
      if (item.service.id == service.id) {
        if (item.quantity > 1) {
          return item.copyWith(quantity: item.quantity - 1);
        }
      }
      return item;
    })
        .where((item) => item.quantity > 0)
        .toList();
  }

  int get totalItems =>
      state.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      state.fold(0, (sum, item) =>
      sum + (item.quantity * item.service.price));

  void clearCart() {
    state = [];
  }
}

final cartProvider =
StateNotifierProvider<CartNotifier, List<CartItem>>(
      (ref) => CartNotifier(),
);