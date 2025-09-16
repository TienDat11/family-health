import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';

part 'realtime_event.dart';
part 'realtime_state.dart';

class RealtimeBloc extends BaseBloc<RealtimeEvent, RealtimeState> {
  RealtimeBloc() : super(RealtimeState.initialize()) {
    on<RealtimeOrderEvent>(_onRealtimeOrderEvent);
  }

  FutureOr<void> _onRealtimeOrderEvent(
    RealtimeOrderEvent event,
    Emitter<RealtimeState> emit,
  ) {
    emit(state.copyWith(orderIds: event.orderIds));
  }
}
