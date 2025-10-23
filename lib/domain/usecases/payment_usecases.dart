import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/requests/month_combo_order_params.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/data/responses/month_combo_order_response.dart';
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
[PostCheckoutUseCase] params = ${params.toJson()}
""");

    late final OrderCreatedModel result;
    try {
      result = await repository.createOrder(params);
      LogUtils.d(
          '[PostCheckoutUseCase] createOrder OK -> orderId=${result.id}');
    } catch (e, st) {
      LogUtils.e('[PostCheckoutUseCase] createOrder FAILED: $e\n$st');
      rethrow;
    }

    final technicianIds = params.orderPackages
        .expand((p) => p.orderServices)
        .expand((s) => s.orderServiceTypes)
        .expand((t) => t.listOrderTechnician ?? const [])
        .map((t) => t.technicianId)
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toSet();

    LogUtils.d(
        '[PostCheckoutUseCase] technicians=${technicianIds.length} -> $technicianIds');

    final failures = <String>[];
    for (final technicianId in technicianIds) {
      try {
        LogUtils.d(
            '[PostCheckoutUseCase] notify -> tech=$technicianId order=${result.id}');
        await notification.createOrder(
          technicianId: technicianId,
          orderId: result.id,
        );
        LogUtils.d('[PostCheckoutUseCase] notify OK -> tech=$technicianId');
      } on FirebaseException catch (e, st) {
        LogUtils.e(
            '[PostCheckoutUseCase] notify FAILED (tech=$technicianId, order=${result.id}) '
            'code=${e.code} msg=${e.message}\n$st');
        failures.add('tech=$technicianId code=${e.code} msg=${e.message}');
      }
    }

    if (failures.isNotEmpty) {
      throw Exception(
        'PostCheckoutUseCase: ${failures.length}/${technicianIds.length} notifications FAILED -> ${failures.join(' | ')}',
      );
    }

    return result.toEntity();
  }

  @override
  void setParams(OrderParams params) {
    this.params = params;
  }
}

class PostCheckoutMonthComboUseCase
    extends UseCaseParams<MonthComboOrderResponse, MonthComboOrderParams> {
  final OrderRepository repository;
  late MonthComboOrderParams params;

  PostCheckoutMonthComboUseCase({required this.repository});

  @override
  Future<MonthComboOrderResponse> exec() {
    return repository.createMonthComboOrder(params);
  }

  @override
  void setParams(MonthComboOrderParams params) {
    this.params = params;
  }
}

class CheckTechnicianAvailabilityParams {
  final String technicianId;
  final DateTime schedule; // date only
  final String serveTime; // HH:mm
  final String busyMinutes;
  CheckTechnicianAvailabilityParams(
      {required this.technicianId,
      required this.schedule,
      required this.serveTime,
      required this.busyMinutes});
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
        busyMinutes: _p.busyMinutes);
  }
}
