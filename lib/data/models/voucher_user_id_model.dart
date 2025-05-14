import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/voucher_user_id_entity.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'voucher_user_id_model.freezed.dart';
part 'voucher_user_id_model.g.dart';

@freezed
class VoucherUserIdModel with _$VoucherUserIdModel {
  const factory VoucherUserIdModel({
    @JsonKey(name: "_id") required String? id,
  }) = _VoucherUserIdModel;

  factory VoucherUserIdModel.fromJson(Map<String, dynamic> json) =>
      _$VoucherUserIdModelFromJson(json);
}

extension VoucherModelExtension on VoucherUserIdModel {
  VoucherUserIdEntity toListEntity() {
    return VoucherUserIdEntity(
      id: id ?? Constants.kEmpty,
    );
  }
}

