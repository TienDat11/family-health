import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/accumulate_commission_statistic_model.dart';
import 'package:glasses/data/models/accumulate_history_model.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/repositories/accumulate_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class AddReferralCodeUseCase extends UseCaseParams<void, String> {
  final StorageRepository storage;
  final AccumulateRepository repository;

  AddReferralCodeUseCase({
    required this.repository,
    required this.storage,
  });

  late String params;

  @override
  Future<void> exec() async {
    final String? profileId = storage.getProfileId();

    if (profileId.isNullOrEmpty) {
      return;
    }

    return repository.addReferralCode(
      userId: profileId!,
      code: params,
    );
  }

  @override
  void setParams(String params) {
    this.params = params;
  }
}

class GetReferralCodeUseCase extends UseCaseParams<AccumulateEntity?, String> {
  final AccumulateRepository repository;

  GetReferralCodeUseCase({required this.repository});

  late String params;

  @override
  Future<AccumulateEntity?> exec() async {
    final ApiListResponse<AccumulateModel> results =
        await repository.getReferralCode(params);

    return results.items.firstOrNull?.toEntity();
  }

  @override
  void setParams(String params) {
    this.params = params;
  }
}

class GetAccumulateHistoryUseCase
    extends UseCaseParams<List<AccumulateHistoryEntity>, String> {
  final AccumulateRepository repository;

  GetAccumulateHistoryUseCase({required this.repository});

  late String params;
  late DateTime? datetime;
  late String? status;
  late String roleUserEnterCode;

  @override
  Future<List<AccumulateHistoryEntity>> exec() async {
    final ApiListResponse<AccumulateModel> accumulates =
        await repository.getReferralCode(params);

    AccumulateModel? accumulate = accumulates.items.firstOrNull;

    if (accumulate == null) {
      return [];
    }

    ApiListResponse<AccumulateHistoryModel> results =
        await repository.getHistories(
      accumulateId: accumulate.id,
      roleUserEnterCode: roleUserEnterCode,
      datetime: datetime,
      status: status,
    );

    LogUtils.d("RESULTS::: ${results.totalElements}");

    return results.items.map((e) => e.toEntity()).toList();
  }

  @override
  void setParams(String params) {
    this.params = params;
  }

  void setDateTime(DateTime? datetime) {
    this.datetime = datetime;
  }

  void setStatus(String? status) {
    this.status = status;
  }

  void setRoleUserEnterCode(String role) {
    roleUserEnterCode = role;
  }
}

class GetAccumulateCommissionStatisticUseCase
    extends UseCaseParams<AccumulateCommissionStatisticEntity, String> {
  final AccumulateRepository repository;

  GetAccumulateCommissionStatisticUseCase({required this.repository});

  late String params;

  @override
  Future<AccumulateCommissionStatisticEntity> exec() async {
    final AccumulateCommissionStatisticModel result =
        await repository.getAccumulateCommissionStatistic(userId: params);
    LogUtils.d("AccumulateCommissionStatisticModel::: ${result.toString()}");
    return result.toEntity();
  }

  @override
  void setParams(String params) {
    this.params = params;
  }
}
