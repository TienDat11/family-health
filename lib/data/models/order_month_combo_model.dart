import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';

part 'order_month_combo_model.freezed.dart';
part 'order_month_combo_model.g.dart';

@freezed
class OrderMonthComboModel with _$OrderMonthComboModel {
  const factory OrderMonthComboModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'orderId') required String orderId,
    @JsonKey(name: 'monthComboId') required ComboModel combo,
    @JsonKey(name: 'listOrderComboPackage')
    required List<OrderComboPackageModel> orderComboPackages,
  }) = _OrderMonthComboModel;

  factory OrderMonthComboModel.fromJson(Map<String, dynamic> json) =>
      _$OrderMonthComboModelFromJson(json);
}
