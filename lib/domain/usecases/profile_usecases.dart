import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ProfileGetUseCase extends UseCase<UserModel> {
  final ProfileRepository repository;

  ProfileGetUseCase({required this.repository});

  @override
  Future<UserModel> exec() async {
    LogUtils.methodIn();
    return repository.getProfile();
  }
}

class DeleteUserUseCase extends UseCaseParams<void, String> {
  late String id;

  final ProfileRepository repository;

  DeleteUserUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.deleteProfile(id: id);
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

class ChangePasswordUseCase extends UseCaseParams<void, ChangePasswordParams> {
  final ProfileRepository repository;

  ChangePasswordUseCase({required this.repository});

  late ChangePasswordParams params;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    final String userId = repository.getUserId();
    return repository.changePassword(userId, params);
  }

  @override
  void setParams(ChangePasswordParams params) {
    this.params = params;
  }
}
