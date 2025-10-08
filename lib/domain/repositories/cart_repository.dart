import 'package:glasses/domain/entities/cart_entity.dart';

abstract class CartRepository {
  Future<void> initialize();
  Future<void> addToCart(CartEntity entity);
  Future<void> updateCart(CartEntity entity);
  Future<void> deleteFromCart(CartEntity entity);
  Future<void> clearBeforeDate(DateTime cutoff);
  Future<void> deleteItemFromCart(
    CartEntity entity,
    CartItemEntity cartItemEntity,
    CartItemOptionEntity option,
  );
  Future<void> deleteComboFromCart(CartEntity entity);
  List<CartEntity> get entities {
    return [];
  }
}
