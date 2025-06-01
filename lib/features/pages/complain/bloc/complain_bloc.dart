import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/complain_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:image_picker/image_picker.dart';

part 'complain_event.dart';
part 'complain_state.dart';

class ComplainBloc extends BaseBloc<ComplainEvent, ComplainState> {
  final CreateComplainUseCase createComplain;
  final StorageRepository storage;

  ComplainBloc({
    required this.storage,
    required this.createComplain,
  }) : super(ComplainState.initial()) {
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
    LogUtils.d("ORDER_ID::: ${event.orderId}");
    state.copyWith(orderId: event.orderId);
  }

  FutureOr<void> _onSubmitComplainEvent(
    OnSubmitComplainEvent event,
    Emitter<ComplainState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      createComplain.setParams(CreateComplainParams(
        orderId: event.orderId,
        clientId: storage.getProfileId(),
        reason: event.reason,
        transactionId: null,
        issue: "Chất lượng dịch vụ",
        type: "khieuNai",
        description: event.description,
      ));
      await createComplain.exec();
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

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
