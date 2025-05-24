import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/payment_details_confirm_entity.dart';

part 'payment_details_confirm_model.freezed.dart';
part 'payment_details_confirm_model.g.dart';

@freezed
class PaymentDetailsConfirmModel with _$PaymentDetailsConfirmModel {
  const factory PaymentDetailsConfirmModel({
    required bool isCashPayment,
    required bool isPayment,
    required bool userConfirmPayment,
    required int totalMoney,
    required int technicianAmount,
    required int depositMoney,
    required String orderStatus,
    required String paymentContent,
  }) = _PaymentDetailsConfirmModel;

  factory PaymentDetailsConfirmModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentDetailsConfirmModelFromJson(json);
}

extension PaymentDetailsConfirmModelX on PaymentDetailsConfirmModel {
  PaymentDetailsConfirmEntity toEntity() {
    return PaymentDetailsConfirmEntity(
      isCashPayment: isCashPayment,
      isPayment: isPayment,
      paymentContent: paymentContent,
      totalPrice: isCashPayment ? depositMoney : totalMoney,
    );
  }
}