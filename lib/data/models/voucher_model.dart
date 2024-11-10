import 'package:freezed_annotation/freezed_annotation.dart';

part 'voucher_model.freezed.dart';
part 'voucher_model.g.dart';

@freezed
class VoucherModel with _$VoucherModel {
  const factory VoucherModel({
    required String code,
    required String name,
    required int percent,
    required int quantity,
    required String objectOfUse,
    required bool isCumulative,
    required bool isChangeByPoint,
    required bool isLocked,
    required int point,
    required String description,
  }) = _VoucherModel;

  factory VoucherModel.fromJson(Map<String, dynamic> json) =>
      _$VoucherModelFromJson(json);
}
