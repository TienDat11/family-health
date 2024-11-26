import 'package:freezed_annotation/freezed_annotation.dart';

part 'ward_model.freezed.dart';
part 'ward_model.g.dart';

@freezed
class WardModel with _$WardModel {
  const factory WardModel({
    required String name,
    required int code,
    required String codename,
    @JsonKey(name: 'division_type') required String divisionType,
  }) = _WardModel;

  factory WardModel.fromJson(Map<String, dynamic> json) =>
      _$WardModelFromJson(json);
}
