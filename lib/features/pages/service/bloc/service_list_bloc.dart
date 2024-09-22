import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';

part 'service_list_event.dart';
part 'service_list_state.dart';

class ServiceListBloc extends Bloc<ServiceListEvent, ServiceListState> {
  final FetchServiceListUseCase fetchServiceListUseCase;
  ServiceListBloc({
    required this.fetchServiceListUseCase,
  }) : super(ServiceListState.initialize()) {
    on<ServiceListInitialize>(_onServiceListInitialize);
  }

  FutureOr<void> _onServiceListInitialize(
    ServiceListInitialize event,
    Emitter<ServiceListState> emit,
  ) {}
}
