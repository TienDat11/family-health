import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/update_location_technician_params.dart';
import 'package:glasses/domain/repositories/technician_repository.dart';

class UpdateLocationTechnicianUseCase
    extends StatelessUseCase<void, UpdateLocationTechnicianParams> {
  final TechnicianRepository repository;
  UpdateLocationTechnicianUseCase({required this.repository});
  @override
  Future<void> exec(UpdateLocationTechnicianParams params) {
    return repository.updateLocation(
      technicianId: params.technicianId,
      latitude: params.latitude,
      longitude: params.longitude,
    );
  }
}
