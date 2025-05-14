import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';

part 'voucher_details_model.freezed.dart';
part 'voucher_details_model.g.dart';

@freezed
class VoucherDetailsModel with _$VoucherDetailsModel {
  const factory VoucherDetailsModel({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'percent') int? percent,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'objectOfUse') String? objectOfUse,
    @JsonKey(name: 'isCumulative') bool? isCumulative,
    @JsonKey(name: 'isChangeByPoint') bool? isChangeByPoint,
    @JsonKey(name: 'isLocked') bool? isLocked,
    @JsonKey(name: 'point') int? point,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: '__v') int? version,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'amount') int? amount,
  }) = _VoucherDetailsModel;

  factory VoucherDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$VoucherDetailsModelFromJson(json);
}

extension VoucherDetailsModelX on VoucherDetailsModel {
  VoucherDetailsEntity toEntity() {
    return VoucherDetailsEntity(
      id: id ?? '',
      code: code ?? '',
      name: name ?? '',
      percent: percent ?? 0,
      quantity: quantity ?? 0,
      objectOfUse: objectOfUse ?? '',
      isCumulative: isCumulative ?? false,
      isChangeByPoint: isChangeByPoint ?? false,
      isLocked: isLocked ?? false,
      point: point ?? 0,
      description: description ?? '',
      createdAt: DateTime.tryParse(createdAt ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(updatedAt ?? '') ?? DateTime.now(),
      version: version ?? 0,
      type: type ?? '',
      image: image ?? '',
      amount: amount ?? 0,
    );
  }
}
