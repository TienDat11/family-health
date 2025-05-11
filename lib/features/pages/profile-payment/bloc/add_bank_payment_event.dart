part of 'add_bank_payment_bloc.dart';

class AddBankPaymentEvent extends BaseEvent {}

class CreateNewBankPaymentEvent extends AddBankPaymentEvent {
  final BankItem bankItem;
  final String account;
  final String name;
  final bool isDefault;

  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  CreateNewBankPaymentEvent({
    required this.bankItem,
    required this.account,
    required this.name,
    required this.isDefault,
    this.onSuccess,
    this.onFailure,
  });
}

class SelectBankDefaultEvent extends AddBankPaymentEvent {
  final bool isDefault;
  SelectBankDefaultEvent({required this.isDefault});
}

class SelectBankItemEvent extends AddBankPaymentEvent {
  final BankItem bankItem;

  SelectBankItemEvent({required this.bankItem});
}
