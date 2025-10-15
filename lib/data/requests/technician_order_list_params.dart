import 'package:glasses/domain/enums/order_status.dart';

class TechnicianOrderListParams {
  final String technicianId;
  final OrderStatus status;
  final int offset;
  final int limit;
  final String? search;
  final DateTime? anchor;
  final Set<String>? seenIds;
  final int? fillTarget;
  final int? maxExtraLoops;

  const TechnicianOrderListParams({
    required this.technicianId,
    required this.status,
    required this.offset,
    required this.limit,
    this.search,
    this.anchor,
    this.seenIds,
    this.fillTarget,
    this.maxExtraLoops,
  });

  TechnicianOrderListParams copyWith({
    String? technicianId,
    OrderStatus? status,
    int? offset,
    int? limit,
    String? search,
    DateTime? anchor,
    Set<String>? seenIds,
    int? fillTarget,
    int? maxExtraLoops,
  }) {
    return TechnicianOrderListParams(
      technicianId: technicianId ?? this.technicianId,
      status: status ?? this.status,
      offset: offset ?? this.offset,
      limit: limit ?? this.limit,
      search: search ?? this.search,
      anchor: anchor ?? this.anchor,
      seenIds: seenIds ?? this.seenIds,
      fillTarget: fillTarget ?? this.fillTarget,
      maxExtraLoops: maxExtraLoops ?? this.maxExtraLoops,
    );
  }
}
