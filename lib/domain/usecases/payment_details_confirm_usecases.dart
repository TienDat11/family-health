import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/payment_details_confirm_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

class PaymentDetailsConfirmUsecases extends UseCaseParams<PaymentDetailsConfirmEntity, String>{
  final OrderRepository repository;
  late String orderId;

  PaymentDetailsConfirmUsecases({required this.repository});

  @override
  void setParams(String orderId) {
    this.orderId = orderId;
  }

  @override
  Future<PaymentDetailsConfirmEntity> exec() async {
    PaymentDetailsConfirmEntity data = await repository.getDetailsOrder(orderId);
    return data;
  }
}