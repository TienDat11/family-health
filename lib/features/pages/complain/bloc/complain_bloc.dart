import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:image_picker/image_picker.dart';

part 'complain_event.dart';
part 'complain_state.dart';

class ComplainBloc extends BaseBloc<ComplainEvent, ComplainState> {
  ComplainBloc() : super(ComplainState.initial()) {
    on<InitialComplainEvent>(_onInitialComplainEvent);
    on<OnChangedComplainEvent>(_onChangedComplainEvent);
    on<OnChangedComplainTypeEvent>(_onChangedComplainTypeEvent);
    on<OnSelectIssueImageEvent>(_onSelectIssueImageEvent);
    on<OnSubmitComplainEvent>(_onSubmitComplainEvent);
  }

  FutureOr<void> _onInitialComplainEvent(
    InitialComplainEvent event,
    Emitter<ComplainState> emit,
  ) {
    state.copyWith(orderId: event.orderId);
  }

  FutureOr<void> _onSubmitComplainEvent(
    OnSubmitComplainEvent event,
    Emitter<ComplainState> emit,
  ) async {}

  FutureOr<void> _onChangedComplainEvent(
    OnChangedComplainEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(complain: event.complain));
  }

  FutureOr<void> _onChangedComplainTypeEvent(
    OnChangedComplainTypeEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(type: event.type));
  }

  FutureOr<void> _onSelectIssueImageEvent(
    OnSelectIssueImageEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(issueImages: event.issueImages));
  }
}
