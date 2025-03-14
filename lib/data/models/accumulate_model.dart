import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/accumulate_history_model.dart';
import 'package:glasses/data/models/commission_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';

part 'accumulate_model.freezed.dart';
part 'accumulate_model.g.dart';

@freezed
class AccumulateModel with _$AccumulateModel {
  const factory AccumulateModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'currentPoint') required int currentPoint,
    @JsonKey(name: 'amount') required int amount,
    @JsonKey(name: 'referralCode') required String referralCode,
    @JsonKey(name: 'numberInvite') required int numberInvite,
    @JsonKey(name: 'numberInviteSuccess') required int numberInviteSuccess,
    @JsonKey(name: 'numberWaiting') required int numberWaiting,
    @JsonKey(name: 'commissionId') required CommissionModel? commission,
    @JsonKey(name: 'listHistoryAccumulate')
    required List<AccumulateHistoryModel>? histories,
  }) = _AccumulateModel;

  factory AccumulateModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateModelFromJson(json);
}

extension AccumulateModelExtension on AccumulateModel {
  AccumulateEntity toEntity() {
    return AccumulateEntity(
      id: id,
      referralCode: referralCode,
      amount: amount,
      currentPoint: currentPoint,
      successInvitation: numberInviteSuccess,
      waitingInvitation: numberWaiting,
      histories: (histories ?? []).map((e) => e.toEntity()).toList(),
    );
  }
}
