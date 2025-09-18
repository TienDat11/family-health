import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'technician_order_event.dart';
part 'technician_order_state.dart';

class TechnicianOrderBloc
    extends BaseBloc<TechnicianOrderEvent, TechnicianOrderState> {
  final FetchTechnicianOrderListUseCase fetchOrders;
  final ConfirmTechnicianOrderUseCase confirmOrder;
  final CancelTechnicianOrderUseCase cancelOrder;
  final UpdateTechnicianOrderUseCase updateOrder;
  final StorageRepository storage;

  TechnicianOrderBloc({
    required this.fetchOrders,
    required this.confirmOrder,
    required this.cancelOrder,
    required this.updateOrder,
    required this.storage,
  }) : super(TechnicianOrderState.initialize()) {
    on<InitializeOrderEvent>(_onInitializeOrder);
    on<RefreshOrderListEvent>(_onRefreshOrderList);
    on<RefreshAllOrderListEvent>(_onRefreshAllOrderList);
    on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
    on<OnConfirmOrderRequestEvent>(_onConfirmOrderRequest);
    on<OnCancelOrderRequestEvent>(_onCancelOrderRequest);
    on<OnUpdateOrderRequestEvent>(_onUpdateOrderRequest);
    on<TechnicianOrderSearchEvent>(_onTechnicianOrderSearch);
    on<TechnicianRealtimeSyncEvent>(_onRealtimeSync);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    fetchOrders.setSearch(null);
    try {
      List<List<TechnicianOrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.map((e) {
          fetchOrders.setParams(e);
          final String? profileId = storage.getProfileId();
          if (!profileId.isNullOrEmpty) {
            fetchOrders.setId(profileId!);
          }
          return fetchOrders.exec();
        }),
      ]);
      Map<OrderStatus, List<TechnicianOrderEntity>> mapEntities = {};
      for (var i = 0; i < OrderStatus.values.length; i++) {
        mapEntities[OrderStatus.values[i]] = List.unmodifiable(orders[i]);
      }
      emit(state.mapWithMapEntities(mapEntities: mapEntities));
      emit(state.copyWith(isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(entities: [], isInitialLoading: false));
      LogUtils.e(e.toString());
    }
  }

  FutureOr<void> _onRefreshAllOrderList(
    RefreshAllOrderListEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      await refreshing(emit: emit);
    } catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onRefreshOrderList(
    RefreshOrderListEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    try {
      fetchOrders.setSearch(null);
      fetchOrders.setParams(state.tabSelected);
      final String? profileId = storage.getProfileId();
      if (!profileId.isNullOrEmpty) {
        fetchOrders.setId(profileId!);
      }
      List<TechnicianOrderEntity> orders = await fetchOrders.exec();
      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    }
  }

  Future<void> refreshing({
    required Emitter<TechnicianOrderState> emit,
  }) async {
    fetchOrders.setSearch(null);
    try {
      List<List<TechnicianOrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.map((e) {
          fetchOrders.setParams(e);
          final String? profileId = storage.getProfileId();
          if (!profileId.isNullOrEmpty) {
            fetchOrders.setId(profileId!);
          }
          return fetchOrders.exec();
        }),
      ]);
      Map<OrderStatus, List<TechnicianOrderEntity>> mapEntities = {};
      for (var i = 0; i < OrderStatus.values.length; i++) {
        mapEntities[OrderStatus.values[i]] = List.unmodifiable(orders[i]);
      }
      emit(state.mapWithMapEntities(mapEntities: mapEntities));
      emit(state.copyWith(isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(entities: [], isInitialLoading: false));
      LogUtils.e(e.toString());
    }
  }

  FutureOr<void> _onConfirmOrderRequest(
    OnConfirmOrderRequestEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    fetchOrders.setSearch(null);
    try {
      emit(state.copyWith(isLoading: true));
      confirmOrder.setParams(event.entity);
      await confirmOrder.exec();
      final tid = storage.getProfileId() ?? '';
      if (tid.isNotEmpty) {
        add(TechnicianRealtimeSyncEvent(
          technicianId: tid,
          orderId: event.entity.orderId,
          status: 'ACCEPTED',
        ));
      }
      await refreshing(emit: emit);
    } catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onUpdateOrderRequest(
    OnUpdateOrderRequestEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchOrders.setSearch(null);
      updateOrder.setTechnicianOrderStatus(event.status);
      await updateOrder.exec();
      await refreshing(emit: emit);
    } catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onCancelOrderRequest(
    OnCancelOrderRequestEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    fetchOrders.setSearch(null);
    try {
      emit(state.copyWith(isLoading: true));
      await cancelOrder.exec();
      final tid = storage.getProfileId() ?? '';
      if (tid.isNotEmpty) {
        add(TechnicianRealtimeSyncEvent(
          technicianId: tid,
          orderId: event.entity.orderId,
          status: 'REJECTED',
        ));
      }
      await refreshing(emit: emit);
    } catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onChangedOrderStatus(
    ChangedOrderStatusEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    fetchOrders.setSearch(null);
    emit(state.copyWith(tabSelected: event.status));
    if (state.mapEntities[event.status] == null ||
        state.mapEntities[event.status]!.isEmpty) {
      try {
        fetchOrders.setParams(event.status);
        final String? profileId = storage.getProfileId();
        if (!profileId.isNullOrEmpty) {
          fetchOrders.setId(profileId!);
        }
        List<TechnicianOrderEntity> orders = await fetchOrders.exec();
        emit(state.copyWith(entities: orders));
      } catch (e) {
        LogUtils.e(e.toString());
      }
    }
  }

  Future<void> _onTechnicianOrderSearch(
    TechnicianOrderSearchEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    final keyword = (event.search)?.trim();
    if (keyword == (state.search ?? '').trim()) {
      return;
    }
    emit(state.copyWith(
      isLoading: true,
      search: keyword!.isEmpty ? null : keyword,
    ));
    try {
      fetchOrders.setParams(state.tabSelected);
      fetchOrders.setSearch(keyword.isEmpty ? null : keyword);
      final results = await fetchOrders.exec();
      emit(state.copyWith(
        entities: results,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: e.toString(),
        isLoading: false,
      ));
    }
  }

  FutureOr<void> _onRealtimeSync(
    TechnicianRealtimeSyncEvent event,
    Emitter<TechnicianOrderState> emit,
  ) async {
    try {
      final rns = RealtimeNotificationService();
      if (event.status == 'ACCEPTED') {
        await rns.acceptOrder(
          technicianId: event.technicianId,
          orderId: event.orderId,
        );
        await rns.acknowledgeOne(event.orderId);
      } else if (event.status == 'REJECTED') {
        await rns.rejectOrder(
          technicianId: event.technicianId,
          orderId: event.orderId,
        );
        await rns.acknowledgeOne(event.orderId);
      }
    } catch (_) {}
  }
}
