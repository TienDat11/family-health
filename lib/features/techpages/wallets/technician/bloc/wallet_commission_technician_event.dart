part of 'wallet_commission_technician_bloc.dart';

class WalletCommissionTechnicianEvent extends BaseEvent {}

class WalletCommissionTechnicianInitialEvent
    extends WalletCommissionTechnicianEvent {
  final DateTime? datetime;
  final String? status;

  WalletCommissionTechnicianInitialEvent({
    this.datetime,
    this.status,
  });
}
