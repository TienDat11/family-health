import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class InitialCartUseCase extends UseCase<List<CartEntity>> {
  final CartRepository repository;
  InitialCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await repository.initialize();
    return Future.value(repository.entities);
  }
}

class FetchPaymentEntitiesUseCase extends UseCase<List<CartEntity>> {
  final CartRepository repository;
  FetchPaymentEntitiesUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await repository.initialize();
    List<CartEntity> cartEntities = List.unmodifiable(repository.entities);
    List<CartEntity> results = [];
    for (var entity in cartEntities) {
      LogUtils.d("PAYMENT: ${entity.items.any((e) => e.isSelected)}");
      if (entity.items.any((e) => e.isSelected)) {
        entity.items = entity.items.where((e) => e.isSelected).toList();
        results.add(entity);
      }
    }
    return Future.value(results);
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
  Future<List<CartEntity>> exec() async {
    await repository.updateCart(entity);
    return Future.value(List.unmodifiable(repository.entities));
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
  Future<List<CartEntity>> exec() async {
    await repository.addToCart(entity);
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

class DeleteItemFromCartUseCase
    extends UseCaseParams<List<CartEntity>, CartEntity> {
  final CartRepository repository;
  late CartEntity entity;
  late CartItemEntity cartItemEntity;

  DeleteItemFromCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await Future.delayed(const Duration(seconds: 1));
    await repository.deleteItemFromCart(entity, cartItemEntity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }

  void setItemParams(CartItemEntity params) {
    cartItemEntity = params;
  }
}
