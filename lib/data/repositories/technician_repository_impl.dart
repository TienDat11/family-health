import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/requests/technician_toggle_receive_tour_request.dart';
import 'package:glasses/data/requests/update_location_technician_params.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/repositories/technician_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TechnicianRepositoryImpl implements TechnicianRepository {
  final ApiClient apiClient;
  final StorageRepository storage;

  TechnicianRepositoryImpl({
    required this.apiClient,
    required this.storage,
  });

  @override
  Future<void> toggleReceiveTour({required bool isOff}) async {
    final userId = storage.getProfileId();
    if (userId == null || userId.isEmpty) {
      throw StateError('Missing profileId for toggleReceiveTour');
    }

    final body = TechnicianToggleReceiveTourRequest(
      isTechnicianOff: isOff,
    ).toJson();

    LogUtils.d("[TechnicianRepositoryImpl] toggleReceiveTour isOff=$isOff, id=$userId");

    await apiClient.patch(
      ApiEndpoints.technicianToggleReceiveTour(userId),
      data: body,
    );
  }
  @override
  Future<void> updateLocation({required String technicianId, required double latitude, required double longitude}) async {
    final params = UpdateLocationTechnicianParams(technicianId: technicianId, latitude: latitude, longitude: longitude);
    await apiClient.patch(ApiEndpoints.updateTechnicianLocation, data: params.toJson());
  }
}
