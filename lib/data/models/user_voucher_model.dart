import 'package:freezed_annotation/freezed_annotation.dart';
import 'voucher_model.dart'; // Đã có VoucherModel ở đây

part 'user_voucher_model.freezed.dart';
part 'user_voucher_model.g.dart';

@freezed
class UserVoucherModel with _$UserVoucherModel {
  const factory UserVoucherModel({
    @JsonKey(name: '_id') required String id, 
    required VoucherModel voucherId,
  }) = _UserVoucherModel;

  factory UserVoucherModel.fromJson(Map<String, dynamic> json) =>
      _$UserVoucherModelFromJson(json);   
}


