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

  NotificationBloc({
    required this.fetchNotificationUsecases,
  }) : super(NotificationState.initialize()) {
    on<InitialNotificationEvent>(_onInitialNotification);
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
}
