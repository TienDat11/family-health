part of 'payment_address_bloc.dart';

class PaymentAddressState extends BaseBlocState {
  final AddressEntity? selected;
  final List<AddressEntity> entities;

  PaymentAddressState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entities = const [],
    this.selected,
  });

  factory PaymentAddressState.initialize() {
    return PaymentAddressState(isInitialLoading: true);
  }

  PaymentAddressState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<AddressEntity>? entities,
    AddressEntity? selected,
  }) {
    return PaymentAddressState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      selected: selected ?? this.selected,
    );
  }
}
