import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/repositories/accumulate_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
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
