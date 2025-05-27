import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';

class FamilyWalletState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;
  FhWalletEntity? wallet;

  FamilyWalletState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
    this.wallet,
  });

  factory FamilyWalletState.initialize() {
    return FamilyWalletState(isInitialLoading: true);
  }

  FamilyWalletState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    UserBankEntity? bankSelected,
    FhWalletEntity? wallet,
  }) {
    return FamilyWalletState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
      wallet: wallet ?? this.wallet,
    );
  }
}
