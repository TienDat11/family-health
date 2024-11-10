import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/order_entity.dart';

abstract class OrderRepository {
  List<OrderEntity> get orders;
  int get totalOrders;
  Future<ApiListResponse<OrderModel>> getOrders();
  Future<OrderModel> getOrderBy({required String id});
}
