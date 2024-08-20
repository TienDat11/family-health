import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc() : super(ForgotPasswordState.initialize()) {
    on<PhoneChanged>(_onPhoneChanged);
    on<PhoneSubmitted>(_onPhoneSubmitted);
  }

  FutureOr<void> _onPhoneChanged(
    PhoneChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(state.copyWith(
      phoneMessage: event.phoneMessage,
    ));
  }

  FutureOr<void> _onPhoneSubmitted(
    PhoneSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(state.loading());
    emit(state.unload());
  }
}
