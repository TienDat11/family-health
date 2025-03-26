import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/voucher_model.dart';

part 'order_package_model.freezed.dart';
part 'order_package_model.g.dart';

@freezed
class OrderPackageModel with _$OrderPackageModel {
  const factory OrderPackageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'orderId') required String orderId,
    @JsonKey(name: 'packageId') required PackageModel? package,
    @JsonKey(name: 'isNumberLucky') required bool? isNumberLucky,
    @JsonKey(name: 'voucherId') required VoucherModel? voucher,
    @JsonKey(name: 'listOrderService')
    required List<OrderServiceModel>? orderServices,
  }) = _OrderPackageModel;

  factory OrderPackageModel.fromJson(Map<String, dynamic> json) =>
      _$OrderPackageModelFromJson(json);
}
