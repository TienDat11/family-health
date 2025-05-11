part of 'family_wallet_management_bloc.dart';

abstract class FamilyWalletManagementEvent extends BaseEvent {}

class InitialFamilyWalletManagementEvent extends FamilyWalletManagementEvent {}

class UserBankSelectedManagementEvent extends FamilyWalletManagementEvent {
  final UserBankEntity entity;

  UserBankSelectedManagementEvent({required this.entity});
}

class AddMoneyToWalletManagementEvent extends FamilyWalletManagementEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final VoidCallback? onAddMoneyFailure;

  AddMoneyToWalletManagementEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
}

class WithdrawMoneyToWalletManagementEvent extends FamilyWalletManagementEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final Function(Exception?)? onAddMoneyFailure;

  WithdrawMoneyToWalletManagementEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
}
