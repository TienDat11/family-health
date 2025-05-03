import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_avatar_params.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:glasses/domain/entities/user_entity.dart';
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

class ProfileQRCodeGetUseCase extends UseCase<QRCodeEntity> {
  final ProfileRepository repository;

  ProfileQRCodeGetUseCase({required this.repository});

  @override
  Future<QRCodeEntity> exec() async {
    LogUtils.methodIn();
    QRCodeModel model = await repository.qrGenerator();
    return model.toEntity();
  }
}

class ProfileQRCodeDownloadUseCase extends UseCase<void> {
  final ProfileRepository repository;

  ProfileQRCodeDownloadUseCase({required this.repository});

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    await repository.qrDownload();
  }
}

class DeleteUserUseCase extends UseCase<void> {
  final ProfileRepository repository;

  DeleteUserUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.deleteProfile();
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

class ChangeUserAvatarUseCase extends UseCaseParams<void, ChangeAvatarParams> {
  final ProfileRepository repository;

  late ChangeAvatarParams params;

  ChangeUserAvatarUseCase({
    required this.repository,
  });

  @override
  Future<void> exec() {
    LogUtils.methodIn();
    return repository.changeAvatar(params.userId, params.file);
  }

  @override
  void setParams(ChangeAvatarParams params) {
    this.params = params;
  }
}

class ChangeProfileUseCase
    extends UseCaseParams<UserModel, ChangeProfileParams> {
  final ProfileRepository repository;

  ChangeProfileUseCase({required this.repository});

  late ChangeProfileParams params;

  @override
  Future<UserModel> exec() async {
    LogUtils.methodIn();
    final String userId = repository.getUserId();
    return repository.changeProfileRepository(userId, params);
  }

  @override
  void setParams(ChangeProfileParams params) {
    this.params = params;
  }
}
