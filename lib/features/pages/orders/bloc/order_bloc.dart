import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends BaseBloc<OrderEvent, OrderState> {
  final FetchOrderListUseCase fetchOrders;
  OrderBloc({
    required this.fetchOrders,
  }) : super(OrderState.initialize()) {
    on<InitializeOrderEvent>(_onInitializeOrder);
    on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<OrderEntity> orders = await fetchOrders.exec();
      LogUtils.d("orders_length: ${orders.length}");
      emit(state.copyWith(entities: orders, isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(entities: [], isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangedOrderStatus(
    ChangedOrderStatusEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(tabSelected: event.status));
    LogUtils.methodOut();
  }
}
