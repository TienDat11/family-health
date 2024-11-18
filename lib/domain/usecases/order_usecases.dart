import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

class FetchOrderListUseCase extends UseCase<List<OrderEntity>> {
  final OrderRepository repository;

  FetchOrderListUseCase({required this.repository});

  @override
  Future<List<OrderEntity>> exec() async {
    // final ApiListResponse<OrderModel> response = await repository.getOrders();
    // return response.items.map((e) => e.toListEntity()).toList();
    return [];
  }
}
