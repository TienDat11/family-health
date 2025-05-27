part of 'wallet_commission_withdraw_bloc.dart';

class WalletCommissionWithdrawEvent extends BaseEvent {}

class InitialWalletCommissionWithdrawEvent
    extends WalletCommissionWithdrawEvent {}

class UserBankSelectedWalletCommissionWithdrawEvent
    extends WalletCommissionWithdrawEvent {
  final UserBankEntity entity;

  UserBankSelectedWalletCommissionWithdrawEvent({required this.entity});
}

class WithdrawMoneyFromWalletCommissionEvent
    extends WalletCommissionWithdrawEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final Function(Exception?)? onAddMoneyFailure;

  WithdrawMoneyFromWalletCommissionEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
}
