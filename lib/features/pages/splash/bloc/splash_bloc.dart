import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  final StorageRepository localStorage;
  final RefreshTokenUseCase fetchRefreshToken;

  SplashBloc({
    required this.localStorage,
    required this.fetchRefreshToken,
  }) : super(SplashState.initial()) {
    on<SplashInitialEvent>(_onSplashInitial);
  }

  Future<void> _onSplashInitial(
    SplashInitialEvent event,
    Emitter<SplashState> emit,
  ) async {
    final accessToken = localStorage.getAccessToken();
    final refreshToken = localStorage.getRefreshToken();
    if (!accessToken.isNullOrEmpty && !refreshToken.isNullOrEmpty) {
      try {
        fetchRefreshToken.setParams(RefreshTokenCredentials(
          accessToken: accessToken!,
          refreshToken: refreshToken!,
        ));
        await fetchRefreshToken.exec();
        event.onInitialSuccess?.call();
      } catch (e) {
        localStorage.clear();
        emit(state.copyWith(isInitialLoading: false));
      }
    } else {
      emit(state.copyWith(isInitialLoading: false));
    }
  }
}
