import 'service_model.dart';

class CartItem {
  final ServiceModel service;
  final int quantity;

  CartItem({
    required this.service,
    required this.quantity,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      service: service,
      quantity: quantity ?? this.quantity,
    );
  }
}