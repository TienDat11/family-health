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

class FetchPaymentEntitiesUseCase extends UseCase<List<CartEntity>> {
  final CartRepository repository;
  FetchPaymentEntitiesUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await repository.initialize();
    List<CartEntity> cartEntities = List.unmodifiable(repository.entities);
    List<CartEntity> results = [];
    for (var entity in cartEntities) {
      if (entity.type == CartType.package) {
        final options = entity.items.expand((e) => e.selectedOptions).toList();
        if (options.any((e) => e.isSelected)) {
          for (var item in entity.items) {
            final selectedOptions = item.selectedOptions.where((e) {
              return e.isSelected;
            }).toList();
            item.selectedOptions = selectedOptions;
          }
          results.add(entity);
        }
      } else if (entity.type == CartType.combo) {
        if (entity.items.every((e) => e.isSelected)) {
          results.add(entity);
        }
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
  late CartItemOptionEntity optionEntity;

  DeleteItemFromCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await Future.delayed(const Duration(seconds: 1));
    await repository.deleteItemFromCart(entity, cartItemEntity, optionEntity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }

  void setItemParams(CartItemEntity params) {
    cartItemEntity = params;
  }

  void setItemOptionParams(CartItemOptionEntity params) {
    optionEntity = params;
  }
}

class DeleteComboFromCartUseCase
    extends UseCaseParams<List<CartEntity>, CartEntity> {
  final CartRepository repository;
  late CartEntity entity;

  DeleteComboFromCartUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await Future.delayed(const Duration(seconds: 1));
    await repository.deleteComboFromCart(entity);
    return Future.value(repository.entities);
  }

  @override
  void setParams(CartEntity params) {
    entity = params;
  }
}

class ClearCartBeforeDateUseCase extends UseCaseParams<List<CartEntity>, DateTime> {
  final CartRepository repository;
  late DateTime cutoff;

  ClearCartBeforeDateUseCase({required this.repository});

  @override
  Future<List<CartEntity>> exec() async {
    await repository.clearBeforeDate(cutoff);
    return Future.value(repository.entities);
  }

  @override
  void setParams(DateTime params) {
    cutoff = params;
  }
}
