import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/repositories/complain_repository.dart';

class CreateComplainUseCase extends UseCaseParams<void, CreateComplainParams> {
  final ComplainRepository repository;

  late CreateComplainParams params;

  CreateComplainUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.createComplain(params: params);
  }

  @override
  void setParams(CreateComplainParams params) {
    this.params = params;
  }
}
