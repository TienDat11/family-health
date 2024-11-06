import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';

class AddToCartUseCase extends UseCaseParams<List<CartEntity>, CartEntity> {
  final CartRepository repository;
  late CartEntity entity;

  AddToCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() {
    repository.addToCart(entity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }
}

class DeleteFromCartUseCase
    extends UseCaseParams<List<CartEntity>, CartEntity> {
  final CartRepository repository;
  late CartEntity entity;

  DeleteFromCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() {
    repository.deleteFromCart(entity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }
}
