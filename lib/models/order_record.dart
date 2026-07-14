import 'cart_line.dart';

class OrderRecord {
  OrderRecord({
    required this.orderNumber,
    required this.createdAt,
    required this.lines,
    required this.total,
    required this.paymentMode,
  });

  final String orderNumber;
  final DateTime createdAt;
  final List<CartLine> lines;
  final double total;
  final String paymentMode;
}
