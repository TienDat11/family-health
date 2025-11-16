import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/technician_order_model.dart';
import 'package:glasses/data/requests/month_combo_order_params.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/data/requests/wait_payment_order_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/data/responses/month_combo_order_response.dart';
import 'package:glasses/domain/entities/payment_details_confirm_entity.dart';
import 'package:glasses/domain/entities/order_payment_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';

abstract class OrderRepository {
  int get totalOrders;
  Future<ApiListResponse<OrderModel>> getOrders();
  Future<ApiListResponse<OrderModel>> getStatusOrders({
    required OrderStatus status,
    String? search,
  });
  Future<OrderModel> getOrderBy({required String id});
  Future<OrderCreatedModel> createOrder(OrderParams params);

  // technicians
  Future<ApiListResponse<TechnicianOrderModel?>> getStatusTechnicianOrders({
    required String id,
    required OrderStatus status,
    String? search,
    required int offset,
    required int limit,
  });

  Future<TechnicianOrderModel> getTechnicianOrderBy({required String id});

  Future<void> updateStatusTechnicianOrders({
    required String id,
    required String orderId,
    required OrderStatus status,
  });

  Future<void> cancelStatusTechnicianOrders({
    required String id,
    required String orderId,
    required OrderStatus status,
    required String reason,
    String? description,
    required int penaltyMoney,
  });

  Future<void> cancelOrder(
    String orderId, {
    String? reason,
    String? description,
  });

  Future<void> validateOrderCombo({
    required String orderMonthComboId,
    bool isValidate = true,
  });

  // technicians
  Future<ApiListResponse<TechnicianOrderModel>> getWaitPaymentOrders({
    WaitPaymentOrderParams? params,
  });

  // Future<void> submitConfirmUser(String orderId);
  // v1
  Future<void> submitConfirmUser({
    required String clientId,
    required String paymentContent,
  });

  Future<PaymentDetailsConfirmEntity> getDetailsOrder(String orderId);
  Future<MonthComboOrderResponse> createMonthComboOrder(MonthComboOrderParams params);

}
