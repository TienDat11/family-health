part of 'add_bank_payment_bloc.dart';

class AddBankPaymentState extends BaseBlocState {
  final BankItem? bankItem;
  final bool isDefault;

  AddBankPaymentState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.bankItem,
    this.isDefault = false,
  });

  factory AddBankPaymentState.initialize() {
    return AddBankPaymentState();
  }

  AddBankPaymentState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    BankItem? bankItem,
    bool? isDefault,
  }) {
    return AddBankPaymentState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      bankItem: bankItem ?? this.bankItem,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
