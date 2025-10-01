import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/repositories/package_service_repository.dart';
import 'package:glasses/domain/repositories/service_repository.dart';

class FetchServiceListUseCase
    extends UseCaseParams<ApiListResponse<PackageModel>, ServiceParams> {
  final ServiceRepository repository;

  late ServiceParams params;

  FetchServiceListUseCase({required this.repository});

  @override
  Future<ApiListResponse<PackageModel>> exec() {
    return repository.fetchPackageList(params);
  }

  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}

class FetchComboListUseCase
    extends UseCaseParams<ApiListResponse<ComboModel>, ServiceParams> {
  final ServiceRepository repository;

  late ServiceParams params;

  FetchComboListUseCase({required this.repository});

  @override
  Future<ApiListResponse<ComboModel>> exec() {
    return repository.fetchComboList(params);
  }

  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}

class FetchPackageDetailUseCase extends UseCaseParams<ServiceEntity, String> {
  final ServiceRepository repository;

  late String id;

  FetchPackageDetailUseCase({required this.repository});

  @override
  Future<ServiceEntity> exec() async {
    final PackageModel entity = await repository.fetchPackage(id: id);
    return entity.toEntity();
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

class FetchComboDetailUseCase extends UseCaseParams<ComboEntity, String> {
  final ServiceRepository repository;

  late String id;

  FetchComboDetailUseCase({required this.repository});

  @override
  Future<ComboEntity> exec() async {
    final ComboModel entity = await repository.fetchCombo(id: id);
    return entity.toEntity();
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

class FetchPackageServiceItemUseCase
    extends UseCaseParams<PackageServiceEntity, String> {
  final PackageServiceRepository repository;

  late String id;

  FetchPackageServiceItemUseCase({required this.repository});

  @override
  Future<PackageServiceEntity> exec() async {
    final ServiceModel response = await repository.fetchPackage(id: id);
    return response.toEntity();
  }

  @override
  void setParams(String params) {
    this.id = params;
  }
}

class FetchServiceRegistrationUseCase
    extends UseCaseParams<ApiListResponse<ServiceModel>, ServiceParams> {
  final ServiceRepository repository;
  FetchServiceRegistrationUseCase({required this.repository});

  @override
  Future<ApiListResponse<ServiceModel>> exec() {
    return repository.fetchRegistrationServiceList(params);
  }

  late ServiceParams params;
  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}

class PostServiceRegistrationUseCase
    extends UseCaseParams<void, RegistrationServiceParams> {
  final ServiceRepository repository;
  PostServiceRegistrationUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.postRegistrationServiceList(params);
  }

  late RegistrationServiceParams params;
  @override
  void setParams(RegistrationServiceParams params) {
    this.params = params;
  }
}

class UpdateServiceRegistrationUseCase
    extends UseCaseParams<void, UpdateRegistrationServiceParams> {
  final ServiceRepository repository;
  UpdateServiceRegistrationUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.updateRegistrationServiceList(
      expertiseId: expertiseId,
      params: params,
    );
  }

  late UpdateRegistrationServiceParams params;

  late String expertiseId;

  void setExpertiseId(id) {
    expertiseId = id;
  }

  @override
  void setParams(UpdateRegistrationServiceParams params) {
    this.params = params;
  }
}

class RemoveServiceRegistrationUseCase extends UseCaseParams<void, String> {
  final ServiceRepository repository;
  RemoveServiceRegistrationUseCase({required this.repository});

  @override
  Future<void> exec() {
    return repository.removeRegistrationServiceList(
      serviceTypeTechnicianId: params,
    );
  }

  late String params;

  @override
  void setParams(String params) {
    this.params = params;
  }
}
