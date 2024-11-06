part of 'cart_bloc.dart';

sealed class CartEvent extends BaseEvent {}

class UpdateCartItemEvent extends CartEvent {
  final CartItemEntity entity;

  UpdateCartItemEvent({
    required this.entity,
  });
}

class AddToCartEvent extends CartEvent {
  final CartEntity entity;
  final List<CartItemEntity> items;

  AddToCartEvent({
    required this.entity,
    this.items = const [],
  });
}
