import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/usecases/voucher_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

sealed class PaymentVoucherDialogEvent extends BaseEvent {}

class OnInitialize extends PaymentVoucherDialogEvent {
  OnInitialize();
}

class OnChooseVoucher extends PaymentVoucherDialogEvent {
  OnChooseVoucher();
}

class PaymentVoucherDialogState extends BaseBlocState {
  final List<VoucherEntity> vouchers;

  PaymentVoucherDialogState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.vouchers = const [],
  });

  factory PaymentVoucherDialogState.initialize() {
    return PaymentVoucherDialogState(
      isInitialLoading: true,
    );
  }

  PaymentVoucherDialogState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<VoucherEntity>? vouchers,
  }) {
    return PaymentVoucherDialogState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      vouchers: vouchers ?? this.vouchers,
    );
  }
}

class PaymentVoucherDialogBloc
    extends BaseBloc<PaymentVoucherDialogEvent, PaymentVoucherDialogState> {
  final FetchVoucherListUseCase fetchVouchers;

  PaymentVoucherDialogBloc({
    required this.fetchVouchers,
  }) : super(PaymentVoucherDialogState.initialize()) {
    on<OnInitialize>(_onInitialize);
    on<OnChooseVoucher>(_onChooseVoucher);
  }

  Future<void> _onInitialize(
    OnInitialize event,
    Emitter<PaymentVoucherDialogState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isInitialLoading: true, errorMessage: null));
    try {
      final result = await fetchVouchers.exec();
      emit(state.copyWith(
        vouchers: result.map((e) => e.voucher).toList(),
        isInitialLoading: false,
      ));
    } catch (e, stack) {
      LogUtils.e('Failed to fetch vouchers');
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  Future<void> _onChooseVoucher(
    OnChooseVoucher event,
    Emitter<PaymentVoucherDialogState> emit,
  ) async {
    // Nếu sau này cần thêm xử lý khi chọn voucher, viết ở đây
  }
}
