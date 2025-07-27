part of 'upgrading_account_bloc.dart';

abstract class UpgradingAccountEvent extends BaseEvent {}

class FetchAccountPackagesEvent extends UpgradingAccountEvent {}

class FetchMonthlyAccountPackagesEvent extends UpgradingAccountEvent {}

class FetchYearlyAccountPackagesEvent extends UpgradingAccountEvent {}

class SelectMonthlyAccountPackagesEvent extends UpgradingAccountEvent {
  final String id;

  SelectMonthlyAccountPackagesEvent({required this.id});
}

class SelectYearlyAccountPackagesEvent extends UpgradingAccountEvent {
  final String id;

  SelectYearlyAccountPackagesEvent({required this.id});
}

class UpgradeAccountPackagesEvent extends UpgradingAccountEvent {
  final UpgradeAccountEntity entity;
  final String userId;
  final String walletId;
  final Function(ManipulateUpgradeAccountEntity)? onSuccess;
  final VoidCallback? onFailure;

  UpgradeAccountPackagesEvent({
    required this.entity,
    required this.userId,
    required this.walletId,
    this.onFailure,
    this.onSuccess,
  });
}
