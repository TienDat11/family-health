import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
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
