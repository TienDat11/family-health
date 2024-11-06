import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class CartRepositoryImpl extends CartRepository {
  final List<CartEntity> _entities = [];

  @override
  void addToCart(CartEntity entity) {
    LogUtils.methodIn();
    _entities.add(entity);
    LogUtils.methodOut();
  }

  @override
  List<CartEntity> get entities => _entities;

  @override
  void deleteFromCart(CartEntity entity) {
    LogUtils.methodIn();
    _entities.removeWhere((e) => e.id == entity.id);
    LogUtils.methodOut();
  }
}
