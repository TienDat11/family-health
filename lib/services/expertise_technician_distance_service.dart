import 'package:glasses/data/models/expertise_technician_distance_response_model.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ExpertiseTechnicianDistanceService {
  final ExpertiseTechnicianRepository _repository;
  final LocationServices _locationServices;

  ExpertiseTechnicianDistanceService({
    required ExpertiseTechnicianRepository repository,
    required LocationServices locationServices,
  })  : _repository = repository,
        _locationServices = locationServices;

  /// Fetch expertise technicians with distance information
  /// If location permission is granted, it will include current location coordinates
  /// Otherwise, it will fetch without location parameters
  Future<ExpertiseTechnicianDistanceResponseModel> fetchTechniciansWithDistance() async {
    try {
      // Check if location permission is granted
      bool hasLocationPermission = await _locationServices.requestLocationPermission();
      
      if (hasLocationPermission) {

        await _locationServices.getCurrentLocation();

        double currentLat = 16.0636497;
        double currentLon = 108.1570732;
        
        LogUtils.d("Fetching technicians with location: lat=$currentLat, lon=$currentLon");
        
        return await _repository.fetchExpertiseTechniciansWithDistance(
          currentLat: currentLat,
          currentLon: currentLon,
        );
      } else {
        // Fetch without location parameters
        LogUtils.d("Fetching technicians without location parameters");
        
        return await _repository.fetchExpertiseTechniciansWithDistance();
      }
    } catch (e) {
      LogUtils.e("Error fetching technicians with distance: $e");
      rethrow;
    }
  }

  Future<ExpertiseTechnicianDistanceResponseModel> fetchTechniciansWithCustomLocation({
    required double latitude,
    required double longitude,
  }) async {
    try {
      LogUtils.d("Fetching technicians with custom location: lat=$latitude, lon=$longitude");
      
      return await _repository.fetchExpertiseTechniciansWithDistance(
        currentLat: latitude,
        currentLon: longitude,
      );
    } catch (e) {
      LogUtils.e("Error fetching technicians with custom location: $e");
      rethrow;
    }
  }
} 