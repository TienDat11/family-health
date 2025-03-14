import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'accumulate_commission_statistic_model.freezed.dart';
part 'accumulate_commission_statistic_model.g.dart';

@freezed
class AccumulateCommissionStatisticModel
    with _$AccumulateCommissionStatisticModel {
  const factory AccumulateCommissionStatisticModel({
    @JsonKey(name: 'amount') required int amount,
    @JsonKey(name: 'countStatusSuccess') required int countStatusSuccess,
    @JsonKey(name: 'countStatusProcessing') required int countStatusProcessing,
    @JsonKey(name: 'countStatusFailed') required int countStatusFailed,
    @JsonKey(name: 'client') required dynamic client,
    @JsonKey(name: 'technician') required dynamic technician,
    @JsonKey(name: 'statusRate') required dynamic statusRate,
    @JsonKey(name: 'commissionClientRate')
    required dynamic commissionClientRate,
  }) = _AccumulateCommissionStatisticModel;

  factory AccumulateCommissionStatisticModel.fromJson(
          Map<String, dynamic> json) =>
      _$AccumulateCommissionStatisticModelFromJson(json);
}

extension AccumulateCommissionStatisticModelExtension
    on AccumulateCommissionStatisticModel {
  double parsePercentage(String percentage) {
    double value = double.parse(percentage.replaceAll('%', ''));

    LogUtils.d("parsePercentage::: $percentage __ $value");
    return value;
  }

  AccumulateCommissionStatisticEntity toEntity() {
    return AccumulateCommissionStatisticEntity(
      amount: amount,
      countStatusSuccess: countStatusSuccess,
      countStatusProcessing: countStatusProcessing,
      countStatusFailed: countStatusFailed,
      countClient: client['countClient'],
      countTechnician: technician['countTechnician'],
      rateStatusSuccess: parsePercentage(statusRate['rateStatusSuccess']),
      rateStatusProcessing: parsePercentage(statusRate['rateStatusProcessing']),
      rateStatusFailed: parsePercentage(statusRate['rateStatusFailed']),
      rateClient_1_99: commissionClientRate['rateClient_1_99'],
      rateClient_100_249: commissionClientRate['rateClient_100_249'],
      rateClient_250_plus: commissionClientRate['rateClient_250_plus'],
    );
  }
}
