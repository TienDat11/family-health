import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/usecases/fetch_notification_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_notification_event.dart';
part 'technician_notification_state.dart';

class TechnicianNotificationBloc extends BaseBloc<TechnicianNotificationEvent, TechnicianNotificationState> {
  final FetchTechnicianNotificationUsecases fetchTechnicianNotificationUsecases;

  TechnicianNotificationBloc({
    required this.fetchTechnicianNotificationUsecases,
  }) : super(TechnicianNotificationState.initialize()) {
    on<InitialTechnicianNotificationEvent>(_onInitialNotification);
  }

  FutureOr<void> _onInitialNotification(
    InitialTechnicianNotificationEvent event,
    Emitter<TechnicianNotificationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final result = await fetchTechnicianNotificationUsecases.exec();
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