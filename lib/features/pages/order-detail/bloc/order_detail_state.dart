part of 'order_detail_bloc.dart';

class OrderDetailState extends BaseBlocState {
  OrderDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  factory OrderDetailState.initialize() {
    return OrderDetailState(isInitialLoading: true);
  }

  OrderDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OrderDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
