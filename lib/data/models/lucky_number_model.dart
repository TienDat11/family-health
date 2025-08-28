import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';

part 'lucky_number_model.freezed.dart';
part 'lucky_number_model.g.dart';

@freezed
class LuckyNumberModel with _$LuckyNumberModel {
  const factory LuckyNumberModel({
    @JsonKey(name: '_id') required String id,
    required String spinStatus,
    required String status,
    required PackageOrString packageId,
    required int luckyNumberCode,
    required dynamic orderId,
    String? transactionCode,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LuckyNumberModel;

  factory LuckyNumberModel.fromJson(Map<String, dynamic> json) =>
      _$LuckyNumberModelFromJson(json);
}

extension LuckyNumberMapper on LuckyNumberModel {
  LuckyNumberEntity? toEntityOrNull() {
    if (spinStatus.toLowerCase() == 'pending') {
      return LuckyNumberEntity(
        packageId: packageId.packageId ?? packageId.packageModel?.id ?? '',
        luckyNumberCode: luckyNumberCode,
        service: packageId.packageModel?.toEntity(),
        transactionCode: transactionCode,
      );
    }
    return null;
  }

  bool get canMapToEntity => spinStatus.toLowerCase() == 'pending';
}
