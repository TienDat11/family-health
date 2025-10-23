import 'package:freezed_annotation/freezed_annotation.dart';

part 'journey_order_model.freezed.dart';
part 'journey_order_model.g.dart';

@freezed
class JourneyOrderModel with _$JourneyOrderModel {
  const factory JourneyOrderModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'date') DateTime? date,
  }) = _JourneyOrderModel;

  factory JourneyOrderModel.fromJson(Map<String, dynamic> json) =>
      _$JourneyOrderModelFromJson(json);
}
