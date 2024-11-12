import 'package:glasses/domain/enums/order_status.dart';

class OrderEntity {
  final String id;
  final String title;
  final OrderStatus status;

  OrderEntity({
    required this.id,
    required this.title,
    required this.status,
  });
}
