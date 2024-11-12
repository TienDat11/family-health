import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class OrderRepository {
  int get totalOrders;
  Future<ApiListResponse<OrderModel>> getOrders();
  Future<ApiListResponse<OrderModel>> getStatusOrders({required String status});
  Future<OrderModel> getOrderBy({required String id});
}
