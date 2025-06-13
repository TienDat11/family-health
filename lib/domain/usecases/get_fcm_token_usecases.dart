import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/repositories/fcm_repository.dart';

class GetFcmTokenUsecases extends UseCase<String?> {
  final FcmRepository repository;

  GetFcmTokenUsecases({required this.repository});

  @override
  Future<String?> exec() async {
    return await repository.getFcmToken();
  }
}
