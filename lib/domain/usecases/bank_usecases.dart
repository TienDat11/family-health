import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/requests/create_user_bank_params.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/repositories/user_bank_repository.dart';

class GetUserBanksUseCase extends UseCase<List<UserBankEntity>> {
  final UserBankRepository repository;

  GetUserBanksUseCase({required this.repository});

  @override
  Future<List<UserBankEntity>> exec() async {
    final responses = await repository.getUserBanks();
    return responses.items.map((e) => e.toEntity()).toList();
  }
}

class CreateUserBankUseCase
    extends UseCaseParams<UserBankEntity, CreateUserBankParams> {
  final UserBankRepository repository;
  late CreateUserBankParams params;

  CreateUserBankUseCase({required this.repository});

  @override
  Future<UserBankEntity> exec() async {
    UserBankModel model = await repository.createUserBank(params: params);
    return model.toEntity();
  }

  @override
  void setParams(CreateUserBankParams params) {
    this.params = params;
  }
}
