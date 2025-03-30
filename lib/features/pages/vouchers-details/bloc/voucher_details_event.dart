part of 'voucher_details_bloc.dart';

sealed class VoucherDetailsEvent extends BaseEvent {}

class InitialVoucherDetailEvent extends VoucherDetailsEvent {
  final String id;

  InitialVoucherDetailEvent({
    required this.id,
  });
}
