import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/technician_toggle_receive_tour_request.dart';
import 'package:glasses/domain/repositories/technician_repository.dart';

class TechnicianToggleReceiveTourUseCase
    extends StatelessUseCase<void, TechnicianToggleReceiveTourRequest> {
  final TechnicianRepository repository;

  TechnicianToggleReceiveTourUseCase({required this.repository});

  @override
  Future<void> exec(TechnicianToggleReceiveTourRequest params) {
    return repository.toggleReceiveTour(isOff: params.isTechnicianOff);
  }
}