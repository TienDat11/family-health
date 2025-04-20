import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/service_combo_detail_rating_count_request.dart';
import 'package:glasses/data/responses/service_combo_detail_rating_count_response.dart';
import 'package:glasses/domain/repositories/service_combo_detail_rating_count_repository.dart';

class ServiceComboDetailRatingCountUseCase
    extends UseCaseParams<ServiceComboDetailRatingCountResponse, ServiceComboDetailRatingCountRequest> {
  final ServiceComboDetailRatingCountRepository repository;

  ServiceComboDetailRatingCountUseCase({required this.repository});

  late ServiceComboDetailRatingCountRequest params;

  @override
  Future<ServiceComboDetailRatingCountResponse> exec() async {
    return await repository.getRatingCountByStar(
      packageId: params.packageId,
      monthComboId: params.monthComboId,
      star: params.star,
      search: params.search,
    );
  }

  @override
  void setParams(ServiceComboDetailRatingCountRequest params) {
    this.params = params;
  }
}