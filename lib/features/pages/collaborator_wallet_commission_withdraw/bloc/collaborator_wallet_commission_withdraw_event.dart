part of 'collaborator_wallet_commission_withdraw_bloc.dart';

class CollaboratorWalletCommissionWithdrawEvent extends BaseEvent {}

class InitialCollaboratorWalletCommissionWithdrawEvent extends CollaboratorWalletCommissionWithdrawEvent {}

class UserBankSelectedCollaboratorWalletCommissionWithdrawEvent extends CollaboratorWalletCommissionWithdrawEvent {
  final UserBankEntity entity;
  UserBankSelectedCollaboratorWalletCommissionWithdrawEvent({required this.entity});
}

class WithdrawMoneyFromCollaboratorWalletCommissionEvent extends CollaboratorWalletCommissionWithdrawEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final Function(Exception?)? onAddMoneyFailure;
  WithdrawMoneyFromCollaboratorWalletCommissionEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
} 