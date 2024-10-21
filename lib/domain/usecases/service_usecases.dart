import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/repositories/service_repository.dart';

class FetchServiceListUseCase
    extends UseCaseParams<List<ServiceListEntity>, ServiceParams> {
  final ServiceRepository repository;

  late ServiceParams params;

  FetchServiceListUseCase({required this.repository});

  @override
  Future<List<ServiceListEntity>> exec() async {
    return [];
    // final responses = await repository.fetchPackageList(params);
    // return responses.map((e) => e.toEntity()).toList();
  }

  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}

class FetchComboListUseCase
    extends UseCaseParams<List<ServiceListEntity>, ServiceParams> {
  final ServiceRepository repository;

  late ServiceParams params;

  FetchComboListUseCase({required this.repository});

  @override
  Future<List<ServiceListEntity>> exec() async {
    return [];
    // final responses = await repository.fetchComboList(params);
    // return responses.map((e) => e.toEntity()).toList();
  }

  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}
