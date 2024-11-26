import 'package:freezed_annotation/freezed_annotation.dart';

part 'district_model.freezed.dart';
part 'district_model.g.dart';

@freezed
class DistrictModel with _$DistrictModel {
  const factory DistrictModel({
    required String name,
    required int code,
    required String codename,
    @JsonKey(name: 'division_type') required String? divisionType,
    @JsonKey(name: 'short_codename') required String? shortCodename,
  }) = _DistrictModel;

  factory DistrictModel.fromJson(Map<String, dynamic> json) =>
      _$DistrictModelFromJson(json);
}
