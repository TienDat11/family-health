import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/technician_order_model.dart';
import 'package:glasses/data/requests/find_tech_order_by_order_id_params.dart';
import 'package:glasses/data/requests/technician_order_list_params.dart';
import 'package:glasses/data/requests/wait_payment_order_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/data/responses/technician_order_list_result.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/services/realtime_notification_service.dart';

class FetchOrderListUseCase
    extends UseCaseParams<List<OrderEntity>, OrderStatus> {
  final OrderRepository repository;
  String? search;

  FetchOrderListUseCase({required this.repository});

  late OrderStatus status;

  @override
  Future<List<OrderEntity>> exec() async {
    ApiListResponse<OrderModel> response = await repository.getStatusOrders(
      status: status,
      search: search,
    );
    return response.items.map((e) => e.toListEntity()).toList();
  }

  @override
  void setParams(OrderStatus params) {
    status = params;
  }

  void setSearch(String? s) {
    search = (s?.trim().isEmpty ?? true) ? null : s?.trim();
  }
}

class FetchTechnicianOrderListUseCase extends UseCaseParams<
    List<TechnicianOrderEntity>, TechnicianOrderListParams> {
  final OrderRepository repository;

  FetchTechnicianOrderListUseCase({required this.repository});

  late TechnicianOrderListParams _params;

  @override
  Future<List<TechnicianOrderEntity>> exec() async {
    final items = <TechnicianOrderEntity>[];
    var offset = _params.offset;
    final limit = _params.limit;
    var anchor = _params.anchor;
    final seen = <String>{...?_params.seenIds};
    final target = _params.fillTarget ?? limit;
    final maxLoops = _params.maxExtraLoops ?? 8;

    var loops = 0;
    while (items.length < target && loops < maxLoops) {
      final ApiListResponse<TechnicianOrderModel?> res =
          await repository.getStatusTechnicianOrders(
        id: _params.technicianId,
        status: _params.status,
        search: _params.search,
        offset: offset,
        limit: limit,
      );

      final batch = res.items
          .whereType<TechnicianOrderModel>()
          .map((e) => e.toListEntity())
          .toList();

      if (batch.isEmpty) break;

      anchor ??= _extractTime(batch.first);

      final filtered = batch.where((e) {
        final t = _extractTime(e);
        return t == null ||
            (anchor != null && t.isBefore(anchor!)) ||
            (anchor != null && t.isAtSameMomentAs(anchor!));
      });

      for (final e in filtered) {
        if (e.id.isNotEmpty && !seen.contains(e.id)) {
          items.add(e);
          seen.add(e.id);
          if (items.length >= target) break;
        }
      }

      if (batch.length < limit) break;

      offset += limit;
      loops += 1;
    }

    return items;
  }

  DateTime? _extractTime(TechnicianOrderEntity e) {
    return e.orderDate;
  }

  @override
  void setParams(TechnicianOrderListParams params) {
    _params = params;
  }

  void setOffset(int offset) => _params = _params.copyWith(offset: offset);
  void setLimit(int limit) => _params = _params.copyWith(limit: limit);
  void setSearch(String? search) => _params = _params.copyWith(search: search);
}

class FetchTechnicianOrdersPagedUseCase extends UseCaseParams<
    TechnicianOrderListResult, TechnicianOrderListParams> {
  final OrderRepository repository;

  FetchTechnicianOrdersPagedUseCase({required this.repository});

  late TechnicianOrderListParams _params;

  @override
  Future<TechnicianOrderListResult> exec() async {
    final collected = <TechnicianOrderEntity>[];
    var offset = _params.offset;
    final limit = _params.limit;
    final target = _params.fillTarget ?? limit;
    final maxExtraLoops = _params.maxExtraLoops ?? 3;
    final seen = {...?_params.seenIds};
    DateTime? anchor = _params.anchor;
    var loop = 0;
    var total = 0;

    while (collected.length < target && loop <= maxExtraLoops) {
      final ApiListResponse<TechnicianOrderModel?> res =
          await repository.getStatusTechnicianOrders(
        id: _params.technicianId,
        status: _params.status,
        search: _params.search,
        offset: offset,
        limit: limit,
      );

      total = res.totalElements;

      var pageItems = res.items
          .whereType<TechnicianOrderModel>()
          .map((e) => e.toListEntity())
          .toList();

      if (anchor == null && pageItems.isNotEmpty) {
        anchor = pageItems.first.orderDate;
      }
      if (anchor != null) {
        pageItems =
            pageItems.where((e) => !e.orderDate.isAfter(anchor!)).toList();
      }

      pageItems = pageItems.where((e) => !seen.contains(e.id)).toList();

      if (pageItems.isNotEmpty) {
        collected.addAll(pageItems);
        for (final it in pageItems) {
          seen.add(it.id);
        }
      }

      offset += limit;
      loop += 1;

      if (res.items.isEmpty) break;
      if (collected.length >= total) break;
    }

    final hasMore = offset < total;
    return TechnicianOrderListResult(
      items: collected,
      nextOffset: offset,
      hasMore: hasMore,
      anchor: anchor,
      seenIds: seen,
      totalElements: total,
    );
  }

  @override
  void setParams(TechnicianOrderListParams params) {
    _params = params;
  }

  void setOffset(int offset) => _params = _params.copyWith(offset: offset);
  void setLimit(int limit) => _params = _params.copyWith(limit: limit);
  void setSearch(String? search) => _params = _params.copyWith(search: search);
}

class FetchTechnicianOrderDetailUseCase
    extends UseCaseParams<TechnicianOrderEntity, String> {
  final OrderRepository repository;

  FetchTechnicianOrderDetailUseCase({required this.repository});

  late String id;

  @override
  Future<TechnicianOrderEntity> exec() async {
    final TechnicianOrderModel response = await repository.getTechnicianOrderBy(
      id: id,
    );
    return response.toListEntity();
  }

  @override
  void setParams(String params) {
    id = params;
  }
}


class FetchOrderDetailUseCase extends UseCaseParams<OrderEntity, String> {
  final OrderRepository repository;

  FetchOrderDetailUseCase({required this.repository});

  late String id;

  @override
  Future<OrderEntity> exec() async {
    final OrderModel response = await repository.getOrderBy(id: id);
    return response.toListEntity();
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

class FindTechnicianOrderByOrderIdUseCase extends UseCaseParams<
    TechnicianOrderEntity?, FindTechOrderByOrderIdParams> {
  final OrderRepository repository;
  final RealtimeNotificationService _realtime = RealtimeNotificationService();

  FindTechnicianOrderByOrderIdUseCase({required this.repository});

  late FindTechOrderByOrderIdParams _params;

  @override
  Future<TechnicianOrderEntity?> exec() async {
    final seen = <String>{};
    var offset = _params.offsetStart;
    final limit = _params.limit;
    DateTime? anchor = _params.anchor;
    var loops = 0;

    while (loops <= _params.maxExtraLoops) {
      final ApiListResponse<TechnicianOrderModel?> res =
          await repository.getStatusTechnicianOrders(
        id: _params.technicianId,
        status: _params.status,
        search: _params.search,
        offset: offset,
        limit: limit,
      );

      var items = res.items
          .whereType<TechnicianOrderModel>()
          .map((e) => e.toListEntity())
          .toList();

      if (items.isEmpty) break;

      if (anchor == null) {
        anchor = items.first.orderDate;
      }

      items = items.where((e) => !e.orderDate.isAfter(anchor!)).toList();
      items = items.where((e) => seen.add(e.id)).toList();

      for (final it in items) {
        if (it.orderId == _params.orderId) {
          if (_params.attachToFirebase) {
            try {
              await _realtime.attachTechOrderIdToNotification(
                technicianId: _params.technicianId,
                orderId: it.orderId,
                technicianOrderId: it.id,
              );
            } catch (_) {}
          }
          return it;
        }
      }

      if (items.length < limit) break;
      offset += limit;
      loops += 1;
    }

    return null;
  }

  @override
  void setParams(FindTechOrderByOrderIdParams params) {
    _params = params;
  }
}

class UpdateTechnicianOrderUseCase extends UseCaseParams<void, String> {
  late String orderId;
  late String technicianOrderId;
  late OrderStatus status;

  final OrderRepository repository;

  UpdateTechnicianOrderUseCase({
    required this.repository,
  });

  @override
  Future<void> exec() async {
    return repository.updateStatusTechnicianOrders(
      id: technicianOrderId,
      orderId: orderId,
      status: status,
    );
  }

  @override
  void setParams(String params) {
    orderId = params;
  }

  void setTechnicianOrderId(String technicianOrderId) {
    this.technicianOrderId = technicianOrderId;
  }

  void setTechnicianOrderStatus(OrderStatus status) {
    this.status = status;
  }
}

class ConfirmTechnicianOrderUseCase
    extends UseCaseParams<void, TechnicianOrderEntity> {
  late TechnicianOrderEntity entity;

  final OrderRepository repository;

  ConfirmTechnicianOrderUseCase({
    required this.repository,
  });

  @override
  Future<void> exec() async {
    return repository.updateStatusTechnicianOrders(
      id: entity.id,
      orderId: entity.orderId,
      status: OrderStatus.received,
    );
  }

  @override
  void setParams(TechnicianOrderEntity params) {
    entity = params;
  }
}

class CancelTechnicianOrderUseCase extends UseCase {
  final OrderRepository repository;

  late String technicianOrderId;
  late String orderId;
  late String reason;
  late int penaltyMoney;
  String? description;

  CancelTechnicianOrderUseCase({
    required this.repository,
  });

  @override
  Future<void> exec() async {
    return repository.cancelStatusTechnicianOrders(
      id: technicianOrderId,
      orderId: orderId,
      status: OrderStatus.cancelled,
      reason: reason,
      description: description,
      penaltyMoney: penaltyMoney,
    );
  }

  void setParams({
    required String technicianOrderId,
    required String orderId,
    required String reason,
    required int penaltyMoney,
    String? description,
  }) {
    this.technicianOrderId = technicianOrderId;
    this.orderId = orderId;
    this.reason = reason;
    this.penaltyMoney = penaltyMoney;
    this.description = description;
  }
}

class CancelOrderUseCase extends UseCase {
  final OrderRepository repository;
  final RealtimeNotificationService _realtime = RealtimeNotificationService();

  late String _orderId;
  late String _reason;
  String? _description;
  List<String> _technicianIds = const [];

  CancelOrderUseCase({required this.repository});

  @override
  Future<void> exec() async {
    await repository.cancelOrder(
      _orderId,
      reason: _reason,
      description: _description,
    );

    if (_technicianIds.isNotEmpty) {
      await _realtime.cancelByClientForMany(
        technicianIds: _technicianIds,
        orderId: _orderId,
      );
    }
  }

  void setParams({
    required String orderId,
    required String reason,
    String? description,
    List<String>? technicianIds,
  }) {
    _orderId = orderId;
    _reason = reason;
    _description = description;
    _technicianIds = (technicianIds ?? const []).toSet().toList();
  }

  void setFromOrder({
    required OrderEntity order,
    required String reason,
    String? description,
  }) {
    _orderId = order.id;
    _reason = reason;
    _description = description;
    final ids = order.technicianIds;

    final set = ids.isNotEmpty ? ids.toSet() : <String>{};
    if (set.isEmpty && (order.services?.isNotEmpty ?? false)) {
      for (final s in order.services!) {
        for (final t in s.serviceTypes) {
          for (final ot in t.orderTechnicians) {
            final tid = ot.technician?.id ?? '';
            if (tid.isNotEmpty) set.add(tid);
          }
        }
      }
    }

    _technicianIds = set.toList();
  }
}

class GetWaitPaymentTechnicianOrderUseCase
    extends UseCaseParams<List<TechnicianOrderEntity>, WaitPaymentOrderParams> {
  WaitPaymentOrderParams? params;

  final OrderRepository repository;

  GetWaitPaymentTechnicianOrderUseCase({
    required this.repository,
  });

  @override
  Future<List<TechnicianOrderEntity>> exec() async {
    final ApiListResponse<TechnicianOrderModel> results =
        await repository.getWaitPaymentOrders(
      params: params,
    );
    return results.items.map((e) => e.toListEntity()).toList();
  }

  @override
  void setParams(WaitPaymentOrderParams params) {
    this.params = params;
  }
}

class ValidateOrderComboUseCase extends UseCaseParams<void, String> {
  final OrderRepository repository;
  String? _orderMonthComboId;

  ValidateOrderComboUseCase({required this.repository});

  @override
  Future<void> exec() async {
    final id = _orderMonthComboId;
    if (id == null || id.isEmpty) {
      throw Exception('orderMonthComboId is required');
    }
    await repository.validateOrderCombo(orderMonthComboId: id, isValidate: true);
  }

  @override
  void setParams(String params) {
    _orderMonthComboId = params;
  }
}
