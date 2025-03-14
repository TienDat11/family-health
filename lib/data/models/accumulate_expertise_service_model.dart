import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';

part 'accumulate_expertise_service_model.freezed.dart';
part 'accumulate_expertise_service_model.g.dart';

@freezed
class AccumulateExpertiseServiceModel with _$AccumulateExpertiseServiceModel {
  const factory AccumulateExpertiseServiceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
  }) = _AccumulateExpertiseServiceModel;

  factory AccumulateExpertiseServiceModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateExpertiseServiceModelFromJson(json);
}

extension AccumulateExpertiseServiceModelExtension
    on AccumulateExpertiseServiceModel {
  AccumulateExpertiseServiceEntity toEntity() {
    return AccumulateExpertiseServiceEntity(
      id: id,
      name: name,
    );
  }
}
