part of 'collaborator_wallet_commission_transaction_bloc.dart';

class CollaboratorWalletCommissionTransactionEvent extends BaseEvent {}

class InitialCollaboratorWalletCommissionTransactionEvent
    extends CollaboratorWalletCommissionTransactionEvent {}

class ChangeTabCollaboratorWalletCommissionTransactionEvent
    extends CollaboratorWalletCommissionTransactionEvent {
  final dynamic currentTab;
  ChangeTabCollaboratorWalletCommissionTransactionEvent(
      {required this.currentTab});
}

class CollaboratorFilterHistoryWalletCommissionTransactionEvent
    extends CollaboratorWalletCommissionTransactionEvent {
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;
  CollaboratorFilterHistoryWalletCommissionTransactionEvent(
      {this.filterDateStart, this.filterDateEnd});
}

class CollaboratorPerformSearchEvent
    extends CollaboratorWalletCommissionTransactionEvent {
  final String searchTerm;
  CollaboratorPerformSearchEvent(this.searchTerm);
}
