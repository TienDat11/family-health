import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/cash_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'wait_payment_event.dart';
part 'wait_payment_state.dart';

class WaitPaymentBloc extends BaseBloc<WaitPaymentEvent, WaitPaymentState> {
  final PostCashTransactionsUseCase createCashTransactions;

  WaitPaymentBloc({
    required this.createCashTransactions,
  }) : super(WaitPaymentState.initialize()) {
    on<CashPaymentEvent>(_onCashPaymentRequest);
  }

  FutureOr<void> _onCashPaymentRequest(
    CashPaymentEvent event,
    Emitter<WaitPaymentState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      createCashTransactions.setParams(CashTransactionParams(
        userId: event.userId,
        walletId: event.walletId,
        orderTechnicianId: event.orderTechnicianId,
        amount: event.amount,
      ));
      CashTransactionManipulateEntity entity =
          await createCashTransactions.exec();
      event.onSuccess?.call(entity);
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
    } finally {
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }
}
