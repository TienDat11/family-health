import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/client_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';

part 'lucky_number_model.freezed.dart';
part 'lucky_number_model.g.dart';

@freezed
class LuckyNumberModel with _$LuckyNumberModel {
  const factory LuckyNumberModel({
    @JsonKey(name: '_id') required String id,
    required String spinStatus,
    required String status,
    required ClientModel clientId,
    required PackageModel packageId,
    required int luckyNumberCode,
    required String orderId,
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
        packageId: packageId.id,
        luckyNumberCode: luckyNumberCode,
      );
    }
    return null;
  }

  bool get canMapToEntity => spinStatus.toLowerCase() == 'pending';
}
