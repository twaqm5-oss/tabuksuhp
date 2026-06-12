import 'cart_item.dart';

class Order {
  final String id;
  final List<CartItem> items;
  final double total;
  final String status;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
  });
}
