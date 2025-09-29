import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/usecases/fetch_notification_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends BaseBloc<NotificationEvent, NotificationState> {
  final FetchNotificationUsecases fetchNotificationUsecases;
  final UnReadNotificationUseCase unReadNotificationUseCase;

  NotificationBloc({
    required this.fetchNotificationUsecases,
    required this.unReadNotificationUseCase,
  }) : super(NotificationState.initialize()) {
    on<InitialNotificationEvent>(_onInitialNotification);
    on<MarkAsReadNotificationEvent>(_onMarkAsReadNotification);
  }

  FutureOr<void> _onInitialNotification(
    InitialNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final result = await fetchNotificationUsecases.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        notifications: result,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
    LogUtils.methodOut();
  }
  FutureOr<void> _onMarkAsReadNotification(
      MarkAsReadNotificationEvent event,
      Emitter<NotificationState> emit,
      ) async {
    final resp = state.notifications;
    if (resp == null) return;

    final list = List<NotificationModel>.from(resp.data);

    final idx = list.indexWhere((n) => n.id == event.notificationId);
    if (idx < 0) return;

    final current = list[idx];

    if (current.isReaded == true) return;

    final prev = current;
    final updated = current.copyWith(isReaded: true);
    list[idx] = updated;

    emit(state.copyWith(
      notifications: resp.copyWith(
        data: list,
      ),
    ));

    try {
      unReadNotificationUseCase.setParams(event.notificationId);
      await unReadNotificationUseCase.exec();
    } catch (e) {
      list[idx] = prev;
      emit(state.copyWith(
        errorMessage: e.toString(),
        notifications: resp.copyWith(
          data: list,
        ),
      ));
    }
  }
}
