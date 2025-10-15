import 'package:glasses/domain/enums/order_status.dart';

class FindTechOrderByOrderIdParams {
  final String technicianId;
  final String orderId;
  final OrderStatus status;
  final int limit;
  final int offsetStart;
  final String? search;
  final DateTime? anchor;
  final int maxExtraLoops;
  final bool attachToFirebase;

  const FindTechOrderByOrderIdParams({
    required this.technicianId,
    required this.orderId,
    this.status = OrderStatus.ordered,
    this.limit = 5,
    this.offsetStart = 0,
    this.search,
    this.anchor,
    this.maxExtraLoops = 8,
    this.attachToFirebase = true,
  });

  FindTechOrderByOrderIdParams copyWith({
    String? technicianId,
    String? orderId,
    OrderStatus? status,
    int? limit,
    int? offsetStart,
    String? search,
    DateTime? anchor,
    int? maxExtraLoops,
    bool? attachToFirebase,
  }) {
    return FindTechOrderByOrderIdParams(
      technicianId: technicianId ?? this.technicianId,
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      limit: limit ?? this.limit,
      offsetStart: offsetStart ?? this.offsetStart,
      search: search ?? this.search,
      anchor: anchor ?? this.anchor,
      maxExtraLoops: maxExtraLoops ?? this.maxExtraLoops,
      attachToFirebase: attachToFirebase ?? this.attachToFirebase,
    );
  }
}
