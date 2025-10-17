import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/data/requests/notification_list_request.dart';
import 'package:glasses/domain/usecases/fetch_notification_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_notification_event.dart';
part 'technician_notification_state.dart';

class TechnicianNotificationBloc
    extends BaseBloc<TechnicianNotificationEvent, TechnicianNotificationState> {
  static const int defaultPageSize = 20;

  final FetchTechnicianNotificationUsecases fetchTechnicianNotificationUsecases;
  final MarkAllNotificationsReadUseCase markAllNotificationsReadUseCase;
  final UnReadNotificationUseCase unReadNotificationUseCase;

  TechnicianNotificationBloc({
    required this.fetchTechnicianNotificationUsecases,
    required this.markAllNotificationsReadUseCase,
    required this.unReadNotificationUseCase,
  }) : super(TechnicianNotificationState.initialize()) {
    on<InitialTechnicianNotificationEvent>(_onInitialNotification);
    on<RefreshTechnicianNotificationEvent>(_onRefreshNotification);
    on<LoadMoreTechnicianNotificationEvent>(_onLoadMoreNotification);
    on<MarkAllTechnicianNotificationsReadEvent>(_onMarkAllNotificationsRead);
    on<MarkAsReadTechnicianNotificationEvent>(_onMarkAsReadNotification);
    on<MarkAsReadTechnicianByContextEvent>(_onMarkAsReadByContext);
  }

  FutureOr<void> _onInitialNotification(
    InitialTechnicianNotificationEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    emit(state.copyWith(
      isInitialLoading: true,
      notifications: <NotificationModel>[],
      offset: 0,
      total: 0,
      hasMore: false,
      resetError: true,
    ));
    await _fetchNotifications(emit, offset: 0, append: false);
  }

  FutureOr<void> _onRefreshNotification(
    RefreshTechnicianNotificationEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    if (state.isRefreshing || state.isInitialLoading || state.isLoading) return;
    emit(state.copyWith(isRefreshing: true, offset: 0, resetError: true));
    await _fetchNotifications(emit, offset: 0, append: false);
  }

  FutureOr<void> _onLoadMoreNotification(
    LoadMoreTechnicianNotificationEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    if (state.isLoading || state.isInitialLoading || !state.hasMore) return;
    emit(state.copyWith(isLoading: true, resetError: true));
    await _fetchNotifications(emit, offset: state.offset, append: true);
  }

  Future<void> _fetchNotifications(
    Emitter<TechnicianNotificationState> emit, {
    required int offset,
    required bool append,
  }) async {
    LogUtils.methodIn();
    try {
      fetchTechnicianNotificationUsecases.setParams(
        NotificationListRequest(limit: state.limit, offset: offset),
      );
      final result = await fetchTechnicianNotificationUsecases.exec();
      final notifications = append
          ? (List<NotificationModel>.from(state.notifications)
            ..addAll(result.data))
          : List<NotificationModel>.from(result.data);
      final hasMore =
          notifications.length < result.total && result.data.isNotEmpty;
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        isRefreshing: false,
        notifications: notifications,
        total: result.total,
        offset: notifications.length,
        hasMore: hasMore,
        resetError: true,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        isRefreshing: false,
        errorMessage: e.toString(),
      ));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onMarkAllNotificationsRead(
    MarkAllTechnicianNotificationsReadEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    if (state.notifications.isEmpty ||
        state.isInitialLoading ||
        state.isRefreshing ||
        state.isLoading) return;
    final previousList = List<NotificationModel>.from(state.notifications);
    final updatedList =
        state.notifications.map((n) => n.copyWith(isReaded: true)).toList();
    emit(state.copyWith(notifications: updatedList, resetError: true));
    try {
      await markAllNotificationsReadUseCase.exec();
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
          errorMessage: e.toString(), notifications: previousList));
    }
  }

  FutureOr<void> _onMarkAsReadNotification(
    MarkAsReadTechnicianNotificationEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    final previousList = List<NotificationModel>.from(state.notifications);
    final updatedList = List<NotificationModel>.from(state.notifications);
    final idx = updatedList.indexWhere((n) => n.id == event.notificationId);
    if (idx < 0) return;
    final current = updatedList[idx];
    if (current.isReaded == true) return;
    updatedList[idx] = current.copyWith(isReaded: true);
    emit(state.copyWith(notifications: updatedList, resetError: true));
    try {
      unReadNotificationUseCase.setParams(event.notificationId);
      await unReadNotificationUseCase.exec();
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
          errorMessage: e.toString(), notifications: previousList));
    }
  }

  FutureOr<void> _onMarkAsReadByContext(
    MarkAsReadTechnicianByContextEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    final list = List<NotificationModel>.from(state.notifications);
    int idx = list.indexWhere((n) {
      final d = n.detail;
      final oid =
          (d?['orderId'] ?? d?['order_id'] ?? d?['order-id'])?.toString();
      final ot = d?['orderTechnicianId'];
      final tid =
          ot is String ? ot : (ot is Map ? ot['_id']?.toString() : null);
      if (event.orderId != null && event.orderId == oid) return true;
      if (event.techOrderId != null && event.techOrderId == tid) return true;
      return false;
    });
    if (idx < 0) return;
    final id = list[idx].id;
    if (id == null) return;
    add(MarkAsReadTechnicianNotificationEvent(id));
  }
}
