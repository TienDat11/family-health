import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PostCheckoutUseCase extends UseCaseParams<void, OrderParams> {
  final OrderRepository repository;

  PostCheckoutUseCase({required this.repository});

  late OrderParams params;

  @override
  Future<void> exec() async {
    await Future.delayed(const Duration(seconds: 2));
    LogUtils.methodIn(message: params.toJson().toString());
    await repository.createOrder(params);
  }

  @override
  void setParams(OrderParams params) {
    this.params = params;
  }
}
