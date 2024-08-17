import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/enums/user_type.dart';

part 'user_type_event.dart';
part 'user_type_state.dart';

class UserTypeBloc extends Bloc<UserTypeEvent, UserTypeState> {
  UserTypeBloc() : super(UserTypeState.initialize()) {
    on<UserTypeChanged>(_onUserTypeChanged);
  }

  FutureOr<void> _onUserTypeChanged(
    UserTypeChanged event,
    Emitter<UserTypeState> emit,
  ) {
    emit(state.copyWith(type: event.type));
  }
}
