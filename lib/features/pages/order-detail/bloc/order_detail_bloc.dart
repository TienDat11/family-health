import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'order_detail_event.dart';
part 'order_detail_state.dart';

class OrderDetailBloc extends BaseBloc<OrderDetailEvent, OrderDetailState> {
  OrderDetailBloc() : super(OrderDetailState.initialize()) {
    on<InitialOrderDetailEvent>(_onInitialOrderDetail);
  }

  FutureOr<void> _onInitialOrderDetail(
    InitialOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(isInitialLoading: true));
    LogUtils.methodOut();
  }
}
