import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/repositories/service_repository.dart';

class FetchServiceListUseCase
    extends UseCaseParams<ApiListResponse<ServiceListEntity>, ServiceParams> {
  final ServiceRepository repository;

  late final ServiceParams params;

  FetchServiceListUseCase({required this.repository});

  @override
  Future<ApiListResponse<ServiceListEntity>> exec() async {
    final responses = await repository.fetchServiceList(params);
    return _convertResponse(responses, (e) => e.toEntity());
  }

  ApiListResponse<ServiceListEntity> _convertResponse(
    ApiListResponse<ServiceModel> response,
    ServiceListEntity Function(ServiceModel model) convertModel,
  ) {
    return ApiListResponse<ServiceListEntity>(
      pageSize: response.pageSize,
      currentPage: response.currentPage,
      totalPages: response.totalPages,
      totalElements: response.totalElements,
      items: response.items.map(convertModel).toList(),
    );
  }

  @override
  void setParams(ServiceParams params) {
    this.params = params;
  }
}
