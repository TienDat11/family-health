import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpState.initialize()) {
    on<ValidateChanged>(_onValidateChanged);
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<SignUpState> emit,
  ) {
    emit(state.copyWith(
      fullNameMessage: event.fullNameMessage,
      passwordMessage: event.passwordMessage,
      phoneMessage: event.phoneMessage,
      emailMessage: event.emailMessage,
      confirmPasswordMessage: event.confirmPasswordMessage,
      referralMessage: event.referralMessage,
    ));
  }
}
