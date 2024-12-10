import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'voucher_model.freezed.dart';
part 'voucher_model.g.dart';

@freezed
class VoucherModel with _$VoucherModel {
  const factory VoucherModel({
    @JsonKey(name: "_id") required String id,
    required String? code,
    required String? name,
    required int? percent,
    required int? quantity,
    required String? objectOfUse,
    required bool? isCumulative,
    required bool? isChangeByPoint,
    required bool? isLocked,
    required int? point,
    required String? description,
  }) = _VoucherModel;

  factory VoucherModel.fromJson(Map<String, dynamic> json) =>
      _$VoucherModelFromJson(json);
}

extension VoucherModelExtension on VoucherModel {
  VoucherEntity toListEntity() {
    return VoucherEntity(
      id: id,
      code: code ?? Constants.kEmpty,
      description: description ?? Constants.kEmpty,
      name: name ?? Constants.kEmpty,
      percent: percent ?? 0,
      quantity: quantity ?? 0,
    );
  }
}
