import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/accumulate_expertise_service_model.dart';
import 'package:glasses/data/models/accumulate_order_model.dart';
import 'package:glasses/data/models/accumulate_order_service_model.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'accumulate_history_model.freezed.dart';
part 'accumulate_history_model.g.dart';

@freezed
class AccumulateHistoryModel with _$AccumulateHistoryModel {
  const factory AccumulateHistoryModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'userIntroduceId') required UserModel? user,
    @JsonKey(name: 'orderServiceId')
    required AccumulateOrderServiceModel? orderService,
    @JsonKey(name: 'orderId') required AccumulateOrderModel? order,
    @JsonKey(name: 'expertiseServiceId')
    required AccumulateExpertiseServiceModel? expertiseService,
    @JsonKey(name: 'isRegister') required bool? isRegister,
    @JsonKey(name: 'status') required String? status,
    @JsonKey(name: 'isOrder') required bool? isOrder,
    @JsonKey(name: 'isPayment') required bool? isPayment,
    @JsonKey(name: 'isUseVoucher') required bool? isUseVoucher,
    @JsonKey(name: 'createdAt') required DateTime? createdAt,
    @JsonKey(name: 'serviceAmount') required int? serviceAmount,
    @JsonKey(name: 'commissionAmount') required int? commissionAmount,
  }) = _AccumulateHistoryModel;

  factory AccumulateHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateHistoryModelFromJson(json);
}

extension AccumulateHistoryModelExtension on AccumulateHistoryModel {
  AccumulateHistoryEntity toEntity() {
    return AccumulateHistoryEntity(
      id: id,
      user: user?.toEntity(),
      orderService: orderService?.toEntity(),
      order: order?.toEntity(),
      expertise: expertiseService?.toEntity(),
      status: status ?? Constants.kEmpty,
      isRegistration: isRegister ?? false,
      isOrdered: isOrder ?? false,
      isCheckedOut: isPayment ?? false,
      hasUsingVoucher: isUseVoucher ?? false,
      createdAt: createdAt ?? DateTime.now(),
      commissionAmount: commissionAmount ?? 0,
      serviceAmount: serviceAmount ?? 0,
    );
  }
}
