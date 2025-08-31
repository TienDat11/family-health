import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/usecases/get_lucky_number_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'fortune_wheel_event.dart';
part 'fortune_wheel_state.dart';

class FortuneWheelBloc extends BaseBloc<FortuneWheelEvent, FortuneWheelState> {
  final GetUserLuckyNumberUseCase fetchUserLuckyNumbers;
  FortuneWheelBloc({
    required this.fetchUserLuckyNumbers,
  }) : super(FortuneWheelState.initialize()) {
    on<InitialFortuneWheelEvent>(_onInitializeFortuneWheel);
  }

  FutureOr<void> _onInitializeFortuneWheel(
    InitialFortuneWheelEvent event,
    Emitter<FortuneWheelState> emit,
  ) async {
    // try {
    //   emit(state.copyWith(isInitialLoading: true));
    //   final List<LuckyNumberEntity> entities =
    //       await fetchUserLuckyNumbers.exec();
    //   emit(state.copyWith(
    //     isInitialLoading: false,
    //     entities: entities,
    //   ));
    // } catch (e) {
    //   LogUtils.e(e.toString());
    //   emit(state.copyWith(isInitialLoading: false));
    // }
    emit(state.copyWith(isInitialLoading: true));
    final List<LuckyNumberEntity> entities = await fetchUserLuckyNumbers.exec();
    emit(state.copyWith(
      isInitialLoading: false,
      entities: entities,
    ));
  }
}
