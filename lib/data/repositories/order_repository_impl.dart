import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/payment_details_confirm_model.dart';
import 'package:glasses/data/models/technician_order_model.dart';
import 'package:glasses/data/requests/month_combo_order_params.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/data/requests/wait_payment_order_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/data/responses/month_combo_order_response.dart';
import 'package:glasses/domain/entities/payment_details_confirm_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class OrderRepositoryImpl extends OrderRepository {
  int _totalElements = 0;

  final ApiClient client;

  OrderRepositoryImpl({required this.client});

  @override
  Future<OrderModel> getOrderBy({required String id}) async {
    Response response = await client.get("${ApiEndpoints.orders}/$id");
    Map<String, dynamic> data = response.data;
    LogUtils.d('data details $id là $data');
    return OrderModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ApiListResponse<OrderModel>> getOrders() async {
    Response response = await client.get(ApiEndpoints.userOrders);
    final responseResult = ApiListResponse.fromJson(
      response.data,
      (json) => OrderModel.fromJson(json as Map<String, dynamic>),
    );
    _totalElements = responseResult.totalElements;
    return responseResult;
  }

  @override
  Future<ApiListResponse<OrderModel>> getStatusOrders({
    required OrderStatus status,
    String? search,
  }) async {
    Map<String, dynamic> queryParameters = {};
    if (status != OrderStatus.all) {
      queryParameters['orderStatus'] = status.value;
    }
    if (search != null && search.isNotEmpty) {
      queryParameters['search'] = search;
    }

    Response response = await client.get(
      ApiEndpoints.userOrders,
      queryParameters: queryParameters,
    );
    final responseResult = ApiListResponse.fromJson(
      response.data,
      (json) => OrderModel.fromJson(json as Map<String, dynamic>),
    );
    _totalElements = responseResult.totalElements;
    return responseResult;
  }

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

  @override
  Future<ApiListResponse<TechnicianOrderModel?>> getStatusTechnicianOrders({
    required String id,
    required OrderStatus status,
    String? search,
    int offset = 0,
    int limit = Constants.kSinglePackageLimit,
  }) async {
    final queryParameters = <String, dynamic>{
      'technicianId': id,
      if (status != OrderStatus.all) 'technicianStatus': status.value,
      if (search != null && search.isNotEmpty) 'search': search,
      'offset': offset,
      'limit': limit,
    };

    final response = await client.get(
      ApiEndpoints.technicianOrders,
      queryParameters: queryParameters,
    );

    final sanitized = sanitizeTechnicianOrdersPayload(response.data);

    final temp = ApiListResponse.fromJson(
      sanitized,
      (json) => tryParseTechnicianOrderModel(json),
    );

    final nonNullItems = temp.items.whereType<TechnicianOrderModel>().toList();
    final fixed = temp.copyWith(items: nonNullItems);
    _totalElements = fixed.totalElements;
    return fixed;
  }

  @override
  Future<void> updateStatusTechnicianOrders({
    required String id,
    required String orderId,
    required OrderStatus status,
  }) {
    LogUtils.methodIn(
      message: """
{ 
  technicianStatus: ${status.value}, 
  orderId: $orderId
}
""",
    );
    return client.patch(
      "${ApiEndpoints.updateTechnicianOrders}/$id",
      data: {
        "technicianStatus": status.value,
        "orderId": orderId,
      },
    );
  }

  @override
  Future<void> cancelStatusTechnicianOrders({
    required String id,
    required String orderId,
    required OrderStatus status,
    required String reason,
    String? description,
    required int penaltyMoney,
  }) {
    LogUtils.methodIn(
      message: """
{
  "technicianStatus": $status,
  "orderId": $orderId,
  "reason": $reason",
  "penaltyMoney": $penaltyMoney,
  "description": ""
}
""",
    );
    return client.patch(
      "${ApiEndpoints.updateTechnicianOrders}/$id",
      data: {
        "technicianStatus": status.value,
        "orderId": orderId,
        "reason": reason,
        "penaltyMoney": penaltyMoney,
        "description": description,
      },
    );
  }

  @override
  Future<TechnicianOrderModel> getTechnicianOrderBy({
    required String id,
  }) async {
    Response response =
        await client.get("${ApiEndpoints.technicianOrders}/$id");
    return TechnicianOrderModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> cancelOrder(
    String orderId, {
    String? reason,
    String? description,
  }) async {
    LogUtils.methodIn(message: """
{
  "reason": $reason,
  "description": $description
}
""");

    client.patch(
      ApiEndpoints.cancelOrders(orderId),
      data: {
        "reason": reason,
        "description": description,
      },
    );
  }

  @override
  Future<ApiListResponse<TechnicianOrderModel>> getWaitPaymentOrders({
    WaitPaymentOrderParams? params,
  }) async {
    LogUtils.methodIn(message: "${params?.toJson()}");

    Map<String, dynamic> queryParameters = params?.toJson() ?? {};

    Response response = await client.get(
      ApiEndpoints.waitPaymentOrders,
      queryParameters: queryParameters,
    );
    final responseResult = ApiListResponse.fromJson(
      response.data,
      (json) => TechnicianOrderModel.fromJson(json as Map<String, dynamic>),
    );

    return responseResult;
  }

  @override
  Future<void> submitConfirmUser({
    required String clientId,
    required String paymentContent,
  }) async {
    final body = {"clientId": clientId, "paymentContent": paymentContent};
    LogUtils.methodIn(message: jsonEncode(body));
    await client.post(ApiEndpoints.paymentOrderCombo, data: body);
  }

  @override
  Future<MonthComboOrderResponse> createMonthComboOrder(
      MonthComboOrderParams params) async {
    final Response res = await client.post(
      ApiEndpoints.orderMonthCombo,
      data: params.toJson(),
    );
    return MonthComboOrderResponse.fromJson(res.data as Map<String, dynamic>);
  }

  @override
  Future<PaymentDetailsConfirmEntity> getDetailsOrder(String orderId) async {
    LogUtils.methodIn(message: """
{
  "orderId": $orderId,
}
""");
    final response = await client.get('${ApiEndpoints.orders}/$orderId');
    LogUtils.d('Response data order details: ${response.data}');
    PaymentDetailsConfirmEntity data =
        PaymentDetailsConfirmModel.fromJson(response.data).toEntity();
    return data;
  }


  @override
  Future<void> validateOrderCombo({
    required String orderMonthComboId,
    bool isValidate = true,
  }) async {
    try {
      final body = {
        "isValidate": isValidate,
        "orderMonthComboId": orderMonthComboId,
      };
      LogUtils.methodIn(message: jsonEncode(body));
      await client.post(ApiEndpoints.validateOrderCombo, data: body);
    } on DioError catch (e) {
      try {
        final data = e.response?.data;
        final msg = (data is Map && data['message'] is String)
            ? data['message'] as String
            : e.message;
        throw Exception(msg);
      } catch (_) {
        rethrow;
      }
    }
  }
}
