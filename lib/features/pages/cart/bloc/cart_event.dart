part of 'cart_bloc.dart';

sealed class CartEvent extends BaseEvent {}

class InitializeCartEvent extends CartEvent {
  InitializeCartEvent();
}

class UpdateCartEvent extends CartEvent {
  final CartEntity entity;

  UpdateCartEvent({
    required this.entity,
  });
}

class UpdateCartItemEvent extends CartEvent {
  final CartItemEntity entity;

  UpdateCartItemEvent({
    required this.entity,
  });
}

class AddToCartEvent extends CartEvent {
  final CartEntity entity;
  final List<CartItemEntity> items;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  AddToCartEvent({
    required this.entity,
    this.items = const [],
    this.onSuccess,
    this.onFailure,
  });
}

class DeleteFromCartEvent extends CartEvent {
  final CartEntity entity;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  DeleteFromCartEvent({
    required this.entity,
    this.onSuccess,
    this.onFailure,
  });
}

class DeleteItemFromCartEvent extends CartEvent {
  final CartEntity cartEntity;
  final CartItemEntity cartItemEntity;
  final CartItemOptionEntity option;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  DeleteItemFromCartEvent({
    required this.cartEntity,
    required this.cartItemEntity,
    required this.option,
    this.onSuccess,
    this.onFailure,
  });
}
