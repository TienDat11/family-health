import 'dart:ui';

import 'package:glasses/core/base_event.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';

abstract class FamilyWalletEvent extends BaseEvent {}

class InitialFamilyWalletEvent extends FamilyWalletEvent {}

class UserBankSelectedEvent extends FamilyWalletEvent {
  final UserBankEntity entity;

  UserBankSelectedEvent({required this.entity});
}

class AddMoneyToWalletEvent extends FamilyWalletEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final VoidCallback? onAddMoneyFailure;

  AddMoneyToWalletEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
}

class WithdrawMoneyToWalletEvent extends FamilyWalletEvent {
  final String value;
  final Function(TransactionManipulateEntity)? onAddMoneySuccess;
  final Function(Exception?)? onAddMoneyFailure;

  WithdrawMoneyToWalletEvent({
    required this.value,
    this.onAddMoneySuccess,
    this.onAddMoneyFailure,
  });
}
