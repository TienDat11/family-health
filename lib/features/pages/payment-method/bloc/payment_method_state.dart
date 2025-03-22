part of 'payment_method_bloc.dart';

class PaymentMethodState extends BaseBlocState {
  final PaymentMethod type;

  PaymentMethodState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.type = PaymentMethod.cash,
  });

  factory PaymentMethodState.initialize() {
    return PaymentMethodState(
      isInitialLoading: false,
      type: PaymentMethod.cash,
    );
  }

  PaymentMethodState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    PaymentMethod? type,
  }) {
    return PaymentMethodState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      type: type ?? this.type,
    );
  }
}
