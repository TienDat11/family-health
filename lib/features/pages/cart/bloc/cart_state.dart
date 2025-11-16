part of 'cart_bloc.dart';

class CartState extends BaseBlocState {
  final List<CartEntity> entities;
  final bool isPayEnabled;

  CartState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entities = const [],
    this.isPayEnabled = true,
  });

  factory CartState.initialize() {
    return CartState();
  }

  CartState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<CartEntity>? entities,
    bool? isPayEnabled,
  }) {
    return CartState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      isPayEnabled: isPayEnabled ?? this.isPayEnabled,
    );
  }

  CartState loading() {
    return copyWith(isLoading: true);
  }

  CartState unloading() {
    return copyWith(isLoading: false);
  }
}
