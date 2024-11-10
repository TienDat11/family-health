import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/models/user_model.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    required DateTime date,
    required DateTime schedule,
    required String serveTime,
    @JsonKey(name: 'clientId') required UserModel client,
    @JsonKey(name: 'addressId') required AddressModel address,
    @JsonKey(name: 'userBankId') required UserBankModel userBank,
    required bool isCashPayment,
    required String note,
    required String orderStatus,
    required String typeNewOld,
    required int totalMoney,
    required DateTime createdAt,
    required DateTime updatedAt,
    // ClientCancelOrder? clientCancelOrderId,
    // List<OrderVoucher> listOrderVoucher,
    // List<OrderService> listOrderService,
    // List<OrderMonthCombo> listOrderMonthCombo,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}
