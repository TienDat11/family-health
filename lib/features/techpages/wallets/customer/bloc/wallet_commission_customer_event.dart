part of 'wallet_commission_customer_bloc.dart';

class WalletCommissionCustomerEvent extends BaseEvent {}

class WalletCommissionCustomerInitialEvent
    extends WalletCommissionCustomerEvent {
  final DateTime? datetime;
  final String? status;

  WalletCommissionCustomerInitialEvent({
    this.datetime,
    this.status,
  });
}
