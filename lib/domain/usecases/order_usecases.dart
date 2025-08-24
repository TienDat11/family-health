import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/technician_order_model.dart';
import 'package:glasses/data/requests/wait_payment_order_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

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

class FetchTechnicianOrderListUseCase
    extends UseCaseParams<List<TechnicianOrderEntity>, OrderStatus> {
  final OrderRepository repository;

  FetchTechnicianOrderListUseCase({required this.repository});

  late OrderStatus status;
  late String technicianId;
  String? search;

  @override
  Future<List<TechnicianOrderEntity>> exec() async {
    ApiListResponse<TechnicianOrderModel> response =
        await repository.getStatusTechnicianOrders(
      id: technicianId,
      status: status,
      search: search,
    );
    return response.items.map((e) => e.toListEntity()).toList();
  }

  void setSearch(String? search) {
    this.search = search;
  }

  void setId(String id) {
    technicianId = id;
  }

  @override
  void setParams(OrderStatus params) {
    status = params;
  }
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

  late String orderId;
  late String reason;
  String? description;

  CancelOrderUseCase({
    required this.repository,
  });

  @override
  Future<void> exec() async {
    return repository.cancelOrder(
      orderId,
      reason: reason,
      description: description,
    );
  }

  void setParams({
    required String orderId,
    required String reason,
    String? description,
  }) {
    this.orderId = orderId;
    this.reason = reason;
    this.description = description;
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
