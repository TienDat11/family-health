import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/combo_entity.dart';

part 'combo_package_model.freezed.dart';
part 'combo_package_model.g.dart';

@freezed
class ComboPackageModel with _$ComboPackageModel {
  factory ComboPackageModel({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'monthComboId') required String? comboId,
    @JsonKey(name: 'price') required int? price,
    @JsonKey(name: 'discount') required int? discount,
    @JsonKey(name: 'numberUse') required int? numberUse,
    @JsonKey(name: 'giveMore') required int? giveMore,
    @JsonKey(name: 'type') required String? type,
  }) = _ComboPackageModel;

  factory ComboPackageModel.fromJson(Map<String, dynamic> json) =>
      _$ComboPackageModelFromJson(json);
}

extension ComboPackageModelExtension on ComboPackageModel {
  PackageComboEntity toEntity() {
    return PackageComboEntity(
      id: id,
      title: name,
      price: price ?? 0,
      discount: discount ?? 0,
      numberUse: numberUse ?? 0,
      giveMore: giveMore ?? 0,
    );
  }
}
