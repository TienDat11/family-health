import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';

class FamilyWalletState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;

  FamilyWalletState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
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
  }) {
    return FamilyWalletState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
    );
  }
}
