import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

part 'order_created_model.freezed.dart';
part 'order_created_model.g.dart';

@freezed
class OrderCreatedModel with _$OrderCreatedModel {
  const factory OrderCreatedModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    required String? bonusCode,
    required String? dateBonus,
    required int numberTurnPrize,
    required int totalNumberTurnPrize,
    required List<String> luckyNumberIds,
    required String date,
    required bool isCashPayment,
    required bool isPayment,
    required String note,
    required String orderStatus,
    required String typeNewOld,
    required int totalMoney,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrderCreatedModel;

  factory OrderCreatedModel.fromJson(Map<String, dynamic> json) =>
      _$OrderCreatedModelFromJson(json);
}

extension OrderModelExtension on OrderCreatedModel {
  OrderCreatedEntity toEntity() {
    return OrderCreatedEntity(
      id: id,
      orderCode: code,
      promotionCode: bonusCode,
      promotionDate:
          (dateBonus == null) ? null : DatetimeUtils.parseIsoDate(dateBonus!),
      totalPrice: totalMoney,
      luckyNumberIds: luckyNumberIds,
      totalNumberTurnPrize: totalNumberTurnPrize
    );
  }
}
