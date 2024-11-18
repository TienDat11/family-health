import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class OrderRepositoryImpl extends OrderRepository {
  final List<OrderEntity> _entities = List.empty();
  int _totalElements = 0;

  final ApiClient client;

  OrderRepositoryImpl({required this.client});

  // @override
  // Future<OrderModel> getOrderBy({required String id}) {
  //   throw UnimplementedError();
  // }

  // @override
  // Future<ApiListResponse<OrderModel>> getOrders() async {
  //   Response response = await client.get(ApiEndpoints.userOrders);
  //   final responseResult = ApiListResponse.fromJson(
  //     response.data,
  //     (json) => OrderModel.fromJson(json as Map<String, dynamic>),
  //   );
  //   _totalElements = responseResult.totalElements;
  //   return responseResult;
  // }

  // @override
  // Future<ApiListResponse<OrderModel>> getStatusOrders(
  //     {required String status}) {
  //   // TODO: implement getStatusOrders
  //   throw UnimplementedError();
  // }

  @override
  int get totalOrders => _totalElements;

  @override
  Future<OrderCreatedModel> createOrder(OrderParams params) async {
    final Response response = await client.post(
      ApiEndpoints.orders,
      data: params.toJson(),
    );
    return OrderCreatedModel.fromJson(response.data as Map<String, dynamic>);
  }
}
