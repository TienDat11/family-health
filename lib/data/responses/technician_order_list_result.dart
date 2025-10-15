import 'package:glasses/domain/entities/technician_order_entity.dart';

class TechnicianOrderListResult {
  final List<TechnicianOrderEntity> items;
  final int nextOffset;
  final bool hasMore;
  final DateTime? anchor;
  final Set<String> seenIds;
  final int totalElements;

  const TechnicianOrderListResult({
    required this.items,
    required this.nextOffset,
    required this.hasMore,
    required this.anchor,
    required this.seenIds,
    required this.totalElements,
  });
}
