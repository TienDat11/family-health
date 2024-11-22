import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/combo_package_model.dart';

part 'order_combo_package_model.freezed.dart';
part 'order_combo_package_model.g.dart';

@freezed
class OrderComboPackageModel with _$OrderComboPackageModel {
  const factory OrderComboPackageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'orderMonthComboId') required String orderMonthComboId,
    @JsonKey(name: 'comboPackageId') required ComboPackageModel comboPackage,
  }) = _OrderComboPackageModel;

  factory OrderComboPackageModel.fromJson(Map<String, dynamic> json) =>
      _$OrderComboPackageModelFromJson(json);
}
