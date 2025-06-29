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
    on<OnChangedOrderComplainTypeEvent>(_onChangedOrderComplainTypeEvent);
    on<OnChangedTransactionComplainTypeEvent>(_onChangedTransactionComplainTypeEvent);
    on<OnChangedIssueTypeEvent>(_onChangedIssueTypeEvent);
    on<OnSelectIssueImageEvent>(_onSelectIssueImageEvent);
    on<OnSubmitComplainEvent>(_onSubmitComplainEvent);
    on<OnChangedComplainTypeEvent>(_onChangedComplainTypeEvent); // Backward compatibility
  }

  FutureOr<void> _onInitialComplainEvent(
    InitialComplainEvent event,
    Emitter<ComplainState> emit,
  ) {
    LogUtils.d("ORDER_ID::: ${event.orderId}");
    LogUtils.d("TRANSACTION_ID::: ${event.transactionId}");
    
    final isTransactionComplain = event.transactionId != null;
    
    emit(state.copyWith(
      orderId: event.orderId,
      transactionId: event.transactionId,
      isTransactionComplain: isTransactionComplain,
    ));
  }

  FutureOr<void> _onSubmitComplainEvent(
    OnSubmitComplainEvent event,
    Emitter<ComplainState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      
      // Determine complain type based on what's provided
      final isTransactionComplain = event.transactionId != null;
      final complainType = isTransactionComplain ? "suCo" : "khieuNai";
      
      createComplain.setParams(CreateComplainParams(
        orderId: isTransactionComplain ? null : event.orderId,
        transactionId: isTransactionComplain ? event.transactionId : null,
        clientId: storage.getProfileId(),
        reason: event.reason,
        issue: event.issue,
        type: complainType,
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

  FutureOr<void> _onChangedOrderComplainTypeEvent(
    OnChangedOrderComplainTypeEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(orderComplainType: event.type));
  }

  FutureOr<void> _onChangedTransactionComplainTypeEvent(
    OnChangedTransactionComplainTypeEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(transactionComplainType: event.type));
  }

  FutureOr<void> _onChangedIssueTypeEvent(
    OnChangedIssueTypeEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(issueType: event.issueType));
  }

  FutureOr<void> _onSelectIssueImageEvent(
    OnSelectIssueImageEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(issueImages: event.issueImages));
  }

  // Backward compatibility handler
  FutureOr<void> _onChangedComplainTypeEvent(
    OnChangedComplainTypeEvent event,
    Emitter<ComplainState> emit,
  ) {
    emit(state.copyWith(orderComplainType: event.type));
  }
}
