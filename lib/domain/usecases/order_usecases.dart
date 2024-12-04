import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/technician_order_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

class FetchOrderListUseCase
    extends UseCaseParams<List<OrderEntity>, OrderStatus> {
  final OrderRepository repository;

  FetchOrderListUseCase({required this.repository});

  late OrderStatus status;

  @override
  Future<List<OrderEntity>> exec() async {
    ApiListResponse<OrderModel> response = await repository.getStatusOrders(
      status: status,
    );
    return response.items.map((e) => e.toListEntity()).toList();
  }

  @override
  void setParams(OrderStatus params) {
    status = params;
  }
}

class FetchTechnicianOrderListUseCase
    extends UseCaseParams<List<TechnicianOrderEntity>, OrderStatus> {
  final OrderRepository repository;

  FetchTechnicianOrderListUseCase({required this.repository});

  late OrderStatus status;
  late String technicianId;

  @override
  Future<List<TechnicianOrderEntity>> exec() async {
    ApiListResponse<TechnicianOrderModel> response =
        await repository.getStatusTechnicianOrders(
      id: technicianId,
      status: status,
    );
    return response.items.map((e) => e.toListEntity()).toList();
  }

  void setId(String id) {
    technicianId = id;
  }

  @override
  void setParams(OrderStatus params) {
    status = params;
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
