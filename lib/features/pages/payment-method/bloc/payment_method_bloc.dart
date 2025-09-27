import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'payment_method_state.dart';
part 'payment_method_event.dart';

class PaymentMethodBloc
    extends BaseBloc<PaymentMethodEvent, PaymentMethodState> {
  PaymentMethodBloc() : super(PaymentMethodState.initialize()) {
    on<InitialPaymentMethodEvent>(_onInitialPayment);
    on<SelectPaymentMethodEvent>(_onSelectPaymentAddress);
  }

  FutureOr<void> _onInitialPayment(
    InitialPaymentMethodEvent event,
    Emitter<PaymentMethodState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isInitialLoading: false, type: event.type));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPaymentAddress(
    SelectPaymentMethodEvent event,
    Emitter<PaymentMethodState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(type: event.type));
    LogUtils.methodOut();
  }
}
