import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/voucher_user_id_model.dart';
import 'voucher_model.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';

part 'user_voucher_model.freezed.dart';
part 'user_voucher_model.g.dart';

@freezed
class UserVoucherModel with _$UserVoucherModel {
  const factory UserVoucherModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "voucherId") required VoucherModel voucherId,
    @JsonKey(name: "userId") required VoucherUserIdModel userId,
  }) = _UserVoucherModel;

  factory UserVoucherModel.fromJson(Map<String, dynamic> json) =>
      _$UserVoucherModelFromJson(json);
}

extension UserVoucherModelExt on UserVoucherModel {
  UserVoucherEntity toEntity() {
    return UserVoucherEntity(
      id: voucherId.id,
      voucher: voucherId.toListEntity(),
      userId: userId.toListEntity(),
    );
  }
}
