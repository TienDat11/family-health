import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/domain/entities/technician_availability_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/domain/repositories/technician_schedule_repository.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PostCheckoutUseCase
    extends UseCaseParams<OrderCreatedEntity, OrderParams> {
  final OrderRepository repository;
  late RealtimeNotificationService notification;
  PostCheckoutUseCase({required this.repository}) {
    notification = RealtimeNotificationService();
  }

  late OrderParams params;

  @override
  Future<OrderCreatedEntity> exec() async {
    LogUtils.methodIn(message: """
${params.toJson()}   
    """);
    final OrderCreatedModel result = await repository.createOrder(params);
    final technicianIds = params.orderPackages
        .expand((package) => package.orderServices)
        .expand((service) => service.orderServiceTypes)
        .expand((type) => type.listOrderTechnician ?? [])
        .map((technician) => technician.technicianId ?? [])
        .toList();

    for (final technicianId in technicianIds) {
      await notification.createOrder(
        technicianId: technicianId,
        orderId: result.id,
      );
    }

    return result.toEntity();
  }

  @override
  void setParams(OrderParams params) {
    this.params = params;
  }
}

class CheckTechnicianAvailabilityParams {
  final String technicianId;
  final DateTime schedule; // date only
  final String serveTime; // HH:mm
  final String busyMinutes;
  CheckTechnicianAvailabilityParams({
    required this.technicianId,
    required this.schedule,
    required this.serveTime,
    required this.busyMinutes
  });
}

class CheckTechnicianAvailabilityUseCase extends UseCaseParams<
    TechnicianAvailabilityEntity, CheckTechnicianAvailabilityParams> {
  final TechnicianScheduleRepository repo;
  late CheckTechnicianAvailabilityParams _p;

  CheckTechnicianAvailabilityUseCase({required this.repo});

  @override
  void setParams(CheckTechnicianAvailabilityParams params) {
    _p = params;
  }

  @override
  Future<TechnicianAvailabilityEntity> exec() {
    return repo.checkAvailability(
      technicianId: _p.technicianId,
      schedule: _p.schedule,
      serveTime: _p.serveTime,
      busyMinutes: _p.busyMinutes
    );
  }
}
