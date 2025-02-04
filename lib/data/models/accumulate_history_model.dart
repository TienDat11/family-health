import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';

part 'accumulate_history_model.freezed.dart';
part 'accumulate_history_model.g.dart';

@freezed
class AccumulateHistoryModel with _$AccumulateHistoryModel {
  const factory AccumulateHistoryModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'userIntroduceId') required UserModel? user,
    @JsonKey(name: 'isRegister') required bool? isRegister,
    @JsonKey(name: 'isOrder') required bool? isOrder,
    @JsonKey(name: 'isPayment') required bool? isPayment,
    @JsonKey(name: 'isUseVoucher') required bool? isUseVoucher,
  }) = _AccumulateHistoryModel;

  factory AccumulateHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateHistoryModelFromJson(json);
}

extension AccumulateHistoryModelExtension on AccumulateHistoryModel {
  AccumulateHistoryEntity toEntity() {
    return AccumulateHistoryEntity(
      id: id,
      user: user?.toEntity(),
      isRegistration: isRegister ?? false,
      isOrdered: isOrder ?? false,
      isCheckedOut: isPayment ?? false,
      hasUsingVoucher: isUseVoucher ?? false,
    );
  }
}
