import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

class ConfirmPaymentUsersUsecases extends UseCaseParams<void, String> {
  final OrderRepository repository;
  late String orderId;
  ConfirmPaymentUsersUsecases({required this.repository});

  @override
  void setParams(String orderId) {
    this.orderId = orderId;
  }

  @override
  Future<void> exec() async {
    await repository.submitConfirmUser(this.orderId);
  }
}
