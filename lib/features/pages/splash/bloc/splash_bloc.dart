import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  final StorageRepository localStorage;

  SplashBloc({
    required this.localStorage,
  }) : super(SplashState.initial()) {
    on<SplashInitialEvent>(_onSplashInitial);
  }

  Future<void> _onSplashInitial(
    SplashInitialEvent event,
    Emitter<SplashState> emit,
  ) async {
    await Future.delayed(const Duration(seconds: 2));
    if (!localStorage.getAccessToken().isNullOrEmpty) {
      event.onInitialSuccess?.call();
    } else {
      emit(state.copyWith(isInitialLoading: false));
    }
  }
}
