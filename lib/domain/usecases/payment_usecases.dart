import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/order_created_model.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PostCheckoutUseCase
    extends UseCaseParams<OrderCreatedEntity, OrderParams> {
  final OrderRepository repository;

  PostCheckoutUseCase({required this.repository});

  late OrderParams params;

  @override
  Future<OrderCreatedEntity> exec() async {
    await Future.delayed(const Duration(seconds: 2));
    LogUtils.methodIn(message: """
${params.toJson()}   
    """);
    final OrderCreatedModel result = await repository.createOrder(params);
    return result.toEntity();
  }

  @override
  void setParams(OrderParams params) {
    this.params = params;
  }
}
