part of 'cart_bloc.dart';

class CartState extends BaseBlocState {
  final List<CartEntity> entities;

  CartState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entities = const [],
  });

  factory CartState.initialize() {
    return CartState();
  }

  CartState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<CartEntity>? entities,
  }) {
    return CartState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
    );
  }

  CartState loading() {
    return copyWith(isLoading: true);
  }

  CartState unloading() {
    return copyWith(isLoading: false);
  }
}
