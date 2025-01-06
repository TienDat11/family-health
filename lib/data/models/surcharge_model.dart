import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'surcharge_model.freezed.dart';
part 'surcharge_model.g.dart';

@freezed
class SurchargeModel with _$SurchargeModel {
  factory SurchargeModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'type') required String? type,
    @JsonKey(name: 'from') required String? from,
    @JsonKey(name: 'to') required String? to,
    @JsonKey(name: 'price') required int? price,
  }) = _SurchargeModel;

  factory SurchargeModel.fromJson(Map<String, dynamic> json) =>
      _$SurchargeModelFromJson(json);
}

extension SurchargeModelExtension on SurchargeModel {
  SurchargeEntity toEntity() {
    return SurchargeEntity(
      id: id,
      type: SurchargeType.tryParse(type),
      from: from ?? Constants.kEmpty,
      to: to ?? Constants.kEmpty,
      price: price ?? Constants.zero,
    );
  }
}
