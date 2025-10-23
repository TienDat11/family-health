import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/repositories/order_repository.dart';

class ConfirmComboPaymentParams {
  final String clientId;
  final String paymentContent;
  ConfirmComboPaymentParams(
      {required this.clientId, required this.paymentContent});
}

class ConfirmPaymentUsersUsecases
    extends UseCaseParams<void, ConfirmComboPaymentParams> {
  final OrderRepository repository;
  late ConfirmComboPaymentParams _params;
  ConfirmPaymentUsersUsecases({required this.repository});

  @override
  void setParams(ConfirmComboPaymentParams params) {
    _params = params;
  }

  @override
  Future<void> exec() async {
    await repository.submitConfirmUser(
      clientId: _params.clientId,
      paymentContent: _params.paymentContent,
    );
  }
}
