part of 'voucher_list_bloc.dart';

sealed class VoucherListEvent extends BaseEvent {}

class InitializeVoucherListEvent extends VoucherListEvent {}

class InitialAccumulatePointVoucherEvent extends VoucherListEvent {}
