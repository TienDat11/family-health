import 'package:freezed_annotation/freezed_annotation.dart';

part 'accumulate_history_model.freezed.dart';
part 'accumulate_history_model.g.dart';

@freezed
class AccumulateHistoryModel with _$AccumulateHistoryModel {
  const factory AccumulateHistoryModel({
    @JsonKey(name: '_id') required String id,
  }) = _AccumulateHistoryModel;

  factory AccumulateHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateHistoryModelFromJson(json);
}
