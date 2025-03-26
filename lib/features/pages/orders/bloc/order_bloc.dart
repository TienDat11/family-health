import 'dart:async';
import 'dart:collection';
import 'dart:ui';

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
  final CancelOrderUseCase cancelOrder;

  OrderBloc({
    required this.fetchOrders,
    required this.cancelOrder,
  }) : super(OrderState.initialize()) {
    on<InitializeOrderEvent>(_onInitializeOrder);
    on<RefreshOrderListEvent>(_onRefreshOrderList);
    on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
    on<CancelOrderStatusEvent>(_onCancelOrder);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<List<OrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.map((e) {
          fetchOrders.setParams(e);
          return fetchOrders.exec();
        }),
      ]);

      Map<OrderStatus, List<OrderEntity>> mapEntities = {};

      for (var i = 0; i < OrderStatus.values.length; i++) {
        mapEntities[OrderStatus.values[i]] = List.unmodifiable(orders[i]);
      }

      LogUtils.d("orders_length: ${orders.length}");
      emit(state.mapWithMapEntities(mapEntities: mapEntities));
      emit(state.copyWith(isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(entities: [], isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshOrderList(
    RefreshOrderListEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrders.setParams(state.tabSelected);
      List<OrderEntity> orders = await fetchOrders.exec();
      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangedOrderStatus(
    ChangedOrderStatusEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    if (state.mapEntities[event.status] == null ||
        state.mapEntities[event.status]!.isEmpty) {
      try {
        fetchOrders.setParams(event.status);
        List<OrderEntity> orders = await fetchOrders.exec();
        emit(state.copyWith(entities: orders, tabSelected: event.status));
      } catch (e) {
        LogUtils.e(e.toString());
        emit(state.copyWith(tabSelected: event.status));
      }
    } else {
      emit(state.copyWith(tabSelected: event.status));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onCancelOrder(
    CancelOrderStatusEvent event,
    Emitter<OrderState> emit,
  ) async {
    try {
      emit(state.copyWith(isInitialLoading: true));

      cancelOrder.setParams(
        orderId: event.orderId,
        reason: event.reason,
        description: event.description,
      );
      await cancelOrder.exec();

      List<List<OrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.map((e) {
          fetchOrders.setParams(e);
          return fetchOrders.exec();
        }),
      ]);

      Map<OrderStatus, List<OrderEntity>> mapEntities = {};

      for (var i = 0; i < OrderStatus.values.length; i++) {
        mapEntities[OrderStatus.values[i]] = List.unmodifiable(orders[i]);
      }

      emit(state.mapWithMapEntities(mapEntities: mapEntities));
      emit(state.copyWith(isInitialLoading: false));
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
      emit(state.copyWith(isInitialLoading: false));
    }
  }
}
