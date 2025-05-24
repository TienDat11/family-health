part of 'fh_wallet_bloc.dart';

class FhWalletState extends BaseBlocState {
  final FhWalletEntity? entity;

  FhWalletState({
    this.entity,
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  factory FhWalletState.initialize() {
    return FhWalletState(
      isInitialLoading: false,
      errorMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  FhWalletState copyWith({FhWalletEntity? entity}) {
    return FhWalletState(
      entity: entity ?? this.entity,
    );
  }
}
