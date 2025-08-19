import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/domain/usecases/get_fcm_token_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:geolocator/geolocator.dart';
import 'package:glasses/services/location_services.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SignInBloc extends BaseBloc<SignInEvent, SignInState> {
  final LoginUseCase loginUseCase;
  final ProfileGetUseCase fetchProfile;
  final GetFcmTokenUsecases fetchFcmToken;

  SignInBloc({
    required this.fetchProfile,
    required this.loginUseCase,
    required this.fetchFcmToken,
  }) : super(SignInState.initialize()) {
    on<LoginRequestEvent>(_onLoginRequest);
    on<ValidateChanged>(_onValidateChanged);
    on<FailureLoginEvent>(_onSignInFailure);
  }

  FutureOr<void> _onSignInFailure(
    FailureLoginEvent event,
    Emitter<SignInState> emit,
  ) {
    emit(
      state.copyWith(errorMessage: event.errorMessage),
    );
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<SignInState> emit,
  ) {
    emit(
      state.copyWith(
        usernameMessage: event.usernameMessage,
        passwordMessage: event.passwordMessage,
        errorMessage: Constants.kEmpty,
      ),
    );
  }

  FutureOr<void> _onLoginRequest(
    LoginRequestEvent event,
    Emitter<SignInState> emit,
  ) async {
    LogUtils.methodIn();
    String username = event.username;
    String password = event.password;
    if (username.isValidUsername && password.isValidPassword) {
      try {
        emit(state.loading());
        final String? deviceId = await fetchFcmToken.exec();
        double latitude = 0;
        double longitude = 0;
        try {
          final hasPermission =
              await LocationServices().requestLocationPermission();
          if (hasPermission) {
            final position = await Geolocator.getCurrentPosition();
            latitude = position.latitude;
            longitude = position.longitude;
          }
        } catch (e) {
          LogUtils.e('Could not get location: ${e.toString()}');
        }
        loginUseCase.setParams(UserCredentials(
          username: username,
          password: password,
          deviceId: deviceId ?? '',
          latitude: latitude,
          longitude: longitude,
        ));
        LogUtils.d('LOGIN LOCATION: latitude=$latitude, longitude=$longitude');
        await loginUseCase.exec();
        await fetchProfile.exec();
        event.onSignInSuccess?.call();
      } on Exception catch (e) {
        LogUtils.e(e.toString());
        event.onSignInFailure?.call();
      } finally {
        emit(state.unloading());
      }
    }
  }
}
