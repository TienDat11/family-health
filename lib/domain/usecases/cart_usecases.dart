import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';

class InitialCartUseCase extends UseCase<List<CartEntity>> {
  final CartRepository repository;
  InitialCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await repository.initialize();
    return Future.value(repository.entities);
  }
}

class FetchCartUseCase extends UseCase<List<CartEntity>> {
  final CartRepository repository;
  FetchCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    return Future.value(repository.entities);
  }
}

class UpdateCartUseCase extends UseCaseParams<List<CartEntity>, CartEntity> {
  final CartRepository repository;
  late CartEntity entity;

  UpdateCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() {
    repository.updateCart(entity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }
}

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
  Future<List<CartEntity>> exec() async {
    await Future.delayed(const Duration(seconds: 1));
    await repository.deleteFromCart(entity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }
}
