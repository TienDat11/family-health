import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_event.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_state.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PaymentSuccessBloc
    extends BaseBloc<PaymentSuccessEvent, PaymentSuccessState> {
  final FetchOrderDetailUseCase fetchOrderDetail;

  PaymentSuccessBloc({
    required this.fetchOrderDetail,
  }) : super(PaymentSuccessState.initialize()) {
    on<PaymentSuccessInitial>(_onInitialize);
    on<PaymentSuccessUnInitial>(_onUnInitialize);
  }

  FutureOr<void> _onInitialize(
    PaymentSuccessInitial event,
    Emitter<PaymentSuccessState> emit,
  ) async {
    LogUtils.methodIn();
    // try {
    //   fetchOrderDetail.setParams(event.orderId);
    //   final OrderEntity order = await fetchOrderDetail.exec();
    //   emit(state.copyWith(
    //     luckyNumbers: order.luckyNumbers ?? [],
    //     isInitialLoading: false,
    //   ));
    // } catch (e) {
    //   LogUtils.e(e.toString());
    // }
    fetchOrderDetail.setParams(event.orderId);
    final OrderEntity order = await fetchOrderDetail.exec();
    emit(state.copyWith(
      luckyNumbers: order.luckyNumbers ?? [],
      isInitialLoading: false,
    ));
    LogUtils.methodOut();
  }

  FutureOr<void> _onUnInitialize(
    PaymentSuccessUnInitial event,
    Emitter<PaymentSuccessState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isInitialLoading: false));
    LogUtils.methodOut();
  }
}
