import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ProfileGetUseCase extends UseCase<UserModel> {
  final ProfileRepository repository;

  ProfileGetUseCase({required this.repository});

  @override
  Future<UserModel> exec() async {
    LogUtils.methodIn();
    await Future.delayed(const Duration(seconds: 3));
    return repository.getProfile();
  }
}
