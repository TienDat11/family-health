import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/statistic_transaction_entity.dart';

part 'statistics_transaction_model.freezed.dart';
part 'statistics_transaction_model.g.dart';

@freezed
class StatusDisplayModel with _$StatusDisplayModel {
  const factory StatusDisplayModel({
    @JsonKey(name: 'PERCENT') required double percent,
    @JsonKey(name: 'color') required String color,
  }) = _StatusDisplayModel;

  factory StatusDisplayModel.fromJson(Map<String, dynamic> json) =>
      _$StatusDisplayModelFromJson(json);
}

extension StatusDisplayModelExtension on StatusDisplayModel {
  StatusDisplayEntity toEntity() {
    return StatusDisplayEntity(percent: percent, color: color);
  }
}

@freezed
class StatisticsTransactionModel with _$StatisticsTransactionModel {
  const factory StatisticsTransactionModel({
    @JsonKey(name: 'PROCESSING') required int processing,
    @JsonKey(name: 'SUCCESS') required int success,
    @JsonKey(name: 'FAILED') required int failed,
    @JsonKey(name: 'PROCESSING_DISPLAY')
    required StatusDisplayModel processingDisplay,
    @JsonKey(name: 'SUCCESS_DISPLAY')
    required StatusDisplayModel successDisplay,
    @JsonKey(name: 'FAILED_DISPLAY') required StatusDisplayModel failedDisplay,
  }) = _StatisticsTransactionModel;

  factory StatisticsTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticsTransactionModelFromJson(json);
}

extension StatisticsTransactionModelExtension on StatisticsTransactionModel {
  StatisticTransactionEntity toEntity() {
    return StatisticTransactionEntity(
      numOfProcessing: processing,
      numOfSuccess: success,
      numOfFailed: failed,
      success: successDisplay.toEntity(),
      failed: failedDisplay.toEntity(),
      process: processingDisplay.toEntity(),
    );
  }
}
