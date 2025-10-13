import 'dart:async';
import 'dart:ui';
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

  Future<void> refreshing({
    required Emitter<TechnicianOrderState> emit,
    bool isSearching = false,
  }) async {
    if (!isSearching) {
      fetchOrders.setSearch(null);
    }
    try {
      final String? profileId = storage.getProfileId();
      if (profileId.isNullOrEmpty) {
        throw Exception("Profile ID not found");
      }
      fetchOrders.setId(profileId!);

      List<List<TechnicianOrderEntity>> orders = await Future.wait([
        ...OrderStatus.values.map((e) {
          fetchOrders.setParams(e);
          return fetchOrders.exec();
        }),
      ]);
      Map<OrderStatus, List<TechnicianOrderEntity>> mapEntities = {};
      for (var i = 0; i < OrderStatus.values.length; i++) {
        mapEntities[OrderStatus.values[i]] = List.unmodifiable(orders[i]);
      }

      final newState = state.mapWithMapEntities(mapEntities: mapEntities);
      emit(newState.copyWith(
        entities: mapEntities[state.tabSelected] ?? [],
        isInitialLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(entities: [], isInitialLoading: false));
      LogUtils.e(e.toString());
    }
  }

  FutureOr<void> _onInitializeOrder(
      InitializeOrderEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    await refreshing(emit: emit);
  }

  FutureOr<void> _onRefreshAllOrderList(
      RefreshAllOrderListEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));
    await refreshing(emit: emit);
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onRefreshOrderList(
      RefreshOrderListEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    try {
      fetchOrders.setSearch(state.search);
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

  FutureOr<void> _onConfirmOrderRequest(
      OnConfirmOrderRequestEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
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
    try {
      emit(state.copyWith(isLoading: true));
      cancelOrder.setParams(
        technicianOrderId: event.technicianOrderId,
        orderId: event.orderId,
        reason: event.reason,
        description: event.note,
        penaltyMoney: event.penaltyMoney,
      );
      await cancelOrder.exec();

      final tid = storage.getProfileId() ?? '';
      if (tid.isNotEmpty) {
        add(TechnicianRealtimeSyncEvent(
          technicianId: tid,
          orderId: event.orderId,
          status: 'REJECTED',
        ));
      }
      await refreshing(emit: emit);
      event.onSuccess?.call();
    } catch (e) {
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onChangedOrderStatus(
      ChangedOrderStatusEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    emit(state.copyWith(tabSelected: event.status));
    final currentEntities = state.mapEntities[event.status];
    if (currentEntities != null) {
      emit(state.copyWith(entities: currentEntities));
    } else {
      await _onRefreshOrderList(RefreshOrderListEvent(), emit);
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
    await refreshing(emit: emit, isSearching: true);
    emit(state.copyWith(isLoading: false));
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
