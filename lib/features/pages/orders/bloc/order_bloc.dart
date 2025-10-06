import 'dart:async';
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
      final currentTab = event.tab ?? state.tabSelected;
      final currentSearch = event.search ?? state.searchKeyword;

      if (currentSearch != null) {
        fetchOrders.setSearch(currentSearch.isEmpty ? null : currentSearch);
      } else {
        fetchOrders.setSearch(null);
      }

      if (event.onlyCurrent) {
        if (currentTab == OrderStatus.complain) {
          final complains = await getOrderComplains.exec();
          emit(state.copyWith(
            tabSelected: currentTab,
            complainEntities: complains,
            isInitialLoading: false,
            searchKeyword: currentSearch,
          ));
        } else {
          fetchOrders.setParams(currentTab);
          final orders = await fetchOrders.exec();
          emit(state.copyWith(
            tabSelected: currentTab,
            entities: orders,
            isInitialLoading: false,
            searchKeyword: currentSearch,
          ));
        }
        LogUtils.methodOut();
        return;
      }

      final statuses = OrderStatus.values.where((e) => e != OrderStatus.complain);
      final orders = await Future.wait(statuses.map((e) {
        fetchOrders.setParams(e);
        return fetchOrders.exec();
      }));

      final mapEntities = <OrderStatus, List<OrderEntity>>{};
      var i = 0;
      for (final s in statuses) {
        mapEntities[s] = List<OrderEntity>.unmodifiable(orders[i]);
        i++;
      }

      final complains = await getOrderComplains.exec();
      final Map<OrderStatus, List<TechnicianComplainEntity>> mapComplainEntities = {
        OrderStatus.complain: List<TechnicianComplainEntity>.unmodifiable(complains),
      };

      emit(state.mapWithMapEntities(
        mapEntities: mapEntities,
        mapComplainEntities: mapComplainEntities,
      ));
      emit(state.copyWith(
        isInitialLoading: false,
        searchKeyword: currentSearch,
        tabSelected: currentTab,
      ));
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
        final complains = await getOrderComplains.exec();
        emit(state.copyWith(complainEntities: complains));
      } else {
        fetchOrders.setParams(state.tabSelected);
        fetchOrders.setSearch(state.searchKeyword?.isEmpty == true ? null : state.searchKeyword);
        final orders = await fetchOrders.exec();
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
          final complains = await getOrderComplains.exec();
          emit(state.copyWith(complainEntities: complains, tabSelected: event.status));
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
          final orders = await fetchOrders.exec();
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
      final s = Set<String>.from(state.cancellingOrderIds)..add(event.orderId);
      emit(state.copyWith(cancellingOrderIds: s));

      cancelOrder.setParams(
        orderId: event.orderId,
        reason: event.reason,
        description: event.description,
      );
      await cancelOrder.exec();

      final afterCancelling = Set<String>.from(s)..remove(event.orderId);
      final cancelled = Set<String>.from(state.cancelledOrderIds)..add(event.orderId);

      emit(state.copyWith(
        cancellingOrderIds: afterCancelling,
        cancelledOrderIds: cancelled,
      ));
      event.onSuccess?.call();
    } catch (e) {
      final s3 = Set<String>.from(state.cancellingOrderIds)..remove(event.orderId);
      LogUtils.e(e.toString());
      event.onFailure?.call();
      emit(state.copyWith(cancellingOrderIds: s3));
    }
  }

  FutureOr<void> _onSearchOrder(
      SearchOrderEvent event,
      Emitter<OrderState> emit,
      ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true, searchKeyword: event.search));
      if (state.isComplainTab) {
        getOrderComplains.setSearch(event.search);
        final complains = await getOrderComplains.exec();
        emit(state.copyWith(complainEntities: complains));
        return;
      }
      fetchOrders.setParams(state.tabSelected);
      fetchOrders.setSearch(event.search.isEmpty ? null : event.search);
      final orders = await fetchOrders.exec();
      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
      LogUtils.methodOut();
    }
  }
}
