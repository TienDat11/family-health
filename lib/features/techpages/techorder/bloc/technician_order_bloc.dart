import 'dart:async';
import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/technician_order_list_params.dart';
import 'package:glasses/data/responses/technician_order_list_result.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'technician_order_event.dart';
part 'technician_order_state.dart';

class TechnicianOrderBloc
    extends BaseBloc<TechnicianOrderEvent, TechnicianOrderState> {
  final FetchTechnicianOrdersPagedUseCase fetchOrdersPaged;
  final ConfirmTechnicianOrderUseCase confirmOrder;
  final CancelTechnicianOrderUseCase cancelOrder;
  final UpdateTechnicianOrderUseCase updateOrder;
  final StorageRepository storage;

  TechnicianOrderBloc({
    required this.fetchOrdersPaged,
    required this.confirmOrder,
    required this.cancelOrder,
    required this.updateOrder,
    required this.storage,
  }) : super(TechnicianOrderState.initialize()) {
    on<InitializeOrderEvent>(_onInitializeOrder);
    on<RefreshOrderListEvent>(_onRefreshOrderList);
    on<RefreshAllOrderListEvent>(_onRefreshAllOrderList);
    on<LoadMoreOrdersEvent>(_onLoadMore);
    on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
    on<OnConfirmOrderRequestEvent>(_onConfirmOrderRequest);
    on<OnCancelOrderRequestEvent>(_onCancelOrderRequest);
    on<OnUpdateOrderRequestEvent>(_onUpdateOrderRequest);
    on<TechnicianOrderSearchEvent>(_onTechnicianOrderSearch);
    on<TechnicianRealtimeSyncEvent>(_onRealtimeSync);
  }

  Future<void> _reloadCurrentTab(
      Emitter<TechnicianOrderState> emit, {
        required bool resetAnchor,
      }) async {
    try {
      final techId = storage.getProfileId();
      if (techId.isNullOrEmpty) throw Exception("Profile ID not found");

      final status = state.tabSelected;
      final size = Constants.kSinglePackageLimit;

      final params = TechnicianOrderListParams(
        technicianId: techId!,
        status: status,
        offset: 0,
        limit: size,
        search: state.search,
        anchor: resetAnchor ? null : state.anchorByStatus[status],
        seenIds: resetAnchor
            ? <String>{}
            : (state.seenIdsByStatus[status] ?? <String>{}),
        fillTarget: size,
        maxExtraLoops: 3,
      );

      fetchOrdersPaged.setParams(params);
      final TechnicianOrderListResult res = await fetchOrdersPaged.exec();

      final anchorBy =
      Map<OrderStatus, DateTime?>.from(state.anchorByStatus)..[status] = res.anchor;

      final seenBy =
      Map<OrderStatus, Set<String>>.from(state.seenIdsByStatus)..[status] = res.seenIds;

      final pageBy = Map<OrderStatus, int>.from(state.pageByStatus)
        ..[status] = res.nextOffset;

      final hasMoreBy =
      Map<OrderStatus, bool>.from(state.hasMoreByStatus)..[status] = res.hasMore;

      final map =
      Map<OrderStatus, List<TechnicianOrderEntity>>.from(state.mapEntities)
        ..[status] = List.unmodifiable(res.items);

      emit(state.copyWith(
        entities: map[status],
        mapEntities: map,
        pageByStatus: pageBy,       // lưu nextOffset
        hasMoreByStatus: hasMoreBy,
        anchorByStatus: anchorBy,
        seenIdsByStatus: seenBy,
        isInitialLoading: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        entities: const [],
        isInitialLoading: false,
      ));
    }
  }

  FutureOr<void> _onInitializeOrder(
      InitializeOrderEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    await _reloadCurrentTab(emit, resetAnchor: true);
  }

  FutureOr<void> _onRefreshAllOrderList(
      RefreshAllOrderListEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));
    await _reloadCurrentTab(emit, resetAnchor: true);
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onRefreshOrderList(
      RefreshOrderListEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    await _reloadCurrentTab(emit, resetAnchor: true);
  }

  FutureOr<void> _onLoadMore(
      LoadMoreOrdersEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    if (state.isLoadingMore) return;
    final status = state.tabSelected;
    final hasMore = state.hasMoreByStatus[status] ?? false;
    if (!hasMore) return;

    emit(state.copyWith(isLoadingMore: true));
    try {
      final techId = storage.getProfileId() ?? '';
      if (techId.isEmpty) {
        emit(state.copyWith(isLoadingMore: false));
        return;
      }

      final size = Constants.kSinglePackageLimit;
      final currentOffset = state.pageByStatus[status] ?? 0;

      final params = TechnicianOrderListParams(
        technicianId: techId,
        status: status,
        offset: currentOffset,
        limit: size,
        search: state.search,
        anchor: state.anchorByStatus[status],
        seenIds: state.seenIdsByStatus[status] ?? <String>{},
        fillTarget: size,
        maxExtraLoops: 3,
      );

      fetchOrdersPaged.setParams(params);
      final res = await fetchOrdersPaged.exec();

      final current =
      List<TechnicianOrderEntity>.from(state.mapEntities[status] ?? const []);
      current.addAll(res.items);

      final pageBy = Map<OrderStatus, int>.from(state.pageByStatus)
        ..[status] = res.nextOffset;

      final seenBy = Map<OrderStatus, Set<String>>.from(state.seenIdsByStatus)
        ..[status] = res.seenIds;

      final hasMoreBy = Map<OrderStatus, bool>.from(state.hasMoreByStatus)
        ..[status] = res.hasMore;

      final map =
      Map<OrderStatus, List<TechnicianOrderEntity>>.from(state.mapEntities)
        ..[status] = List.unmodifiable(current);

      emit(state.copyWith(
        entities: map[status],
        mapEntities: map,
        pageByStatus: pageBy,       // lưu nextOffset
        hasMoreByStatus: hasMoreBy,
        seenIdsByStatus: seenBy,
        isLoadingMore: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  FutureOr<void> _onChangedOrderStatus(
      ChangedOrderStatusEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    emit(state.copyWith(tabSelected: event.status));
    final cached = state.mapEntities[event.status];
    if (cached != null && cached.isNotEmpty) {
      emit(state.copyWith(entities: cached));
    } else {
      await _reloadCurrentTab(emit, resetAnchor: true);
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
      await _reloadCurrentTab(emit, resetAnchor: true);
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
      await _reloadCurrentTab(emit, resetAnchor: true);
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
      await _reloadCurrentTab(emit, resetAnchor: true);
      event.onSuccess?.call();
    } catch (e) {
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _onTechnicianOrderSearch(
      TechnicianOrderSearchEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    final keyword = (event.search)?.trim();
    if (keyword == (state.search ?? '').trim()) return;
    emit(state.copyWith(
      isLoading: true,
      search: (keyword?.isEmpty ?? true) ? null : keyword,
    ));
    await _reloadCurrentTab(emit, resetAnchor: true);
    emit(state.copyWith(isLoading: false));
  }

  FutureOr<void> _onRealtimeSync(
      TechnicianRealtimeSyncEvent event,
      Emitter<TechnicianOrderState> emit,
      ) async {
    try {
      final rns = RealtimeNotificationService();
      if (event.status == 'ACCEPTED') {
        await rns.acceptOrder(technicianId: event.technicianId, orderId: event.orderId);
        await rns.acknowledgeOne(event.orderId);
      } else if (event.status == 'REJECTED') {
        await rns.rejectOrder(technicianId: event.technicianId, orderId: event.orderId);
        await rns.acknowledgeOne(event.orderId);
      }
    } catch (_) {}
  }
}
