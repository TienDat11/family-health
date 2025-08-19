import 'dart:async';
import 'dart:collection';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/complain_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends BaseBloc<OrderEvent, OrderState> {
  final FetchOrderListUseCase fetchOrders;
  final CancelOrderUseCase cancelOrder;
  final GetOrderComplainsUseCase getOrderComplains;

  OrderBloc({
    required this.fetchOrders,
    required this.cancelOrder,
    required this.getOrderComplains,
  }) : super(OrderState.initialize()) {
    on<InitializeOrderEvent>(_onInitializeOrder);
    on<RefreshOrderListEvent>(_onRefreshOrderList);
    on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
    on<CancelOrderStatusEvent>(_onCancelOrder);
    on<SearchOrderEvent>(_onSearchOrder);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrders.setSearch(null);
      List<List<OrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.where((e) => e != OrderStatus.complain).map((e) {
          fetchOrders.setParams(e);
          return fetchOrders.exec();
        }),
      ]);

      Map<OrderStatus, List<OrderEntity>> mapEntities = {};

      for (var i = 0;
          i < OrderStatus.values.where((e) => e != OrderStatus.complain).length;
          i++) {
        mapEntities[OrderStatus.values
            .where((e) => e != OrderStatus.complain)
            .elementAt(i)] = List.unmodifiable(orders[i]);
      }

      List<TechnicianComplainEntity> complains = await getOrderComplains.exec();
      Map<OrderStatus, List<TechnicianComplainEntity>> mapComplainEntities = {
        OrderStatus.complain: List.unmodifiable(complains),
      };

      LogUtils.d("orders_length: ${orders.length}");
      emit(state.mapWithMapEntities(
        mapEntities: mapEntities,
        mapComplainEntities: mapComplainEntities,
      ));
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
      if (state.isComplainTab) {
        List<TechnicianComplainEntity> complains =
            await getOrderComplains.exec();
        emit(state.copyWith(complainEntities: complains));
      } else {
        fetchOrders.setParams(state.tabSelected);
        List<OrderEntity> orders = await fetchOrders.exec();
        emit(state.copyWith(entities: orders));
      }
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
    fetchOrders.setSearch(null);
    if (event.status == OrderStatus.complain) {
      if (state.mapComplainEntities[event.status] == null ||
          state.mapComplainEntities[event.status]!.isEmpty) {
        try {
          List<TechnicianComplainEntity> complains =
              await getOrderComplains.exec();
          emit(state.copyWith(
              complainEntities: complains, tabSelected: event.status));
        } catch (e) {
          LogUtils.e(e.toString());
          emit(state.copyWith(tabSelected: event.status));
        }
      } else {
        emit(state.copyWith(tabSelected: event.status));
      }
    } else {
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
        ...OrderStatus.values.where((e) => e != OrderStatus.complain).map((e) {
          fetchOrders.setParams(e);
          return fetchOrders.exec();
        }),
      ]);

      Map<OrderStatus, List<OrderEntity>> mapEntities = {};

      for (var i = 0;
          i < OrderStatus.values.where((e) => e != OrderStatus.complain).length;
          i++) {
        mapEntities[OrderStatus.values
            .where((e) => e != OrderStatus.complain)
            .elementAt(i)] = List.unmodifiable(orders[i]);
      }

      // Refresh complains
      List<TechnicianComplainEntity> complains = await getOrderComplains.exec();
      Map<OrderStatus, List<TechnicianComplainEntity>> mapComplainEntities = {
        OrderStatus.complain: List.unmodifiable(complains),
      };

      emit(state.mapWithMapEntities(
        mapEntities: mapEntities,
        mapComplainEntities: mapComplainEntities,
      ));
      emit(state.copyWith(isInitialLoading: false));
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  FutureOr<void> _onSearchOrder(
    SearchOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));

      if (state.isComplainTab) {
        getOrderComplains.setSearch(event.search);
        final complains = await getOrderComplains.exec();
        emit(state.copyWith(complainEntities: complains));
        return;
      }

      fetchOrders.setParams(state.tabSelected);
      fetchOrders.setSearch(event.search);
      List<OrderEntity> orders = await fetchOrders.exec();

      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
      LogUtils.methodOut();
    }
  }
}
