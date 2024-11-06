import 'package:glasses/domain/entities/cart_entity.dart';

abstract class CartRepository {
  void addToCart(CartEntity entity);
  void deleteFromCart(CartEntity entity);

  List<CartEntity> get entities {
    return [];
  }
}
