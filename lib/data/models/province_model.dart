import 'package:freezed_annotation/freezed_annotation.dart';

part 'province_model.freezed.dart';
part 'province_model.g.dart';

@freezed
class ProvinceModel with _$ProvinceModel {
  const factory ProvinceModel({
    @JsonKey(name: '_id') required String id,
    required String name,
    required int code,
    required String codename,
    @JsonKey(name: 'division_type') required String divisionType,
    @JsonKey(name: 'phone_code') required int phoneCode,
  }) = _ProvinceModel;

  factory ProvinceModel.fromJson(Map<String, dynamic> json) =>
      _$ProvinceModelFromJson(json);
}
