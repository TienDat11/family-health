import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'fh_wallet_event.dart';
part 'fh_wallet_state.dart';

class FhWalletBloc extends BaseBloc<FhWalletEvent, FhWalletState> {
  final EventBus _eventBus = EventBus();
  StreamSubscription? _walletSubscription;

  FhWalletBloc() : super(FhWalletState.initialize()) {
    on<InitialFhWalletEvent>(_onInitialWallet);
    on<UpdateFhWalletEvent>(_onUpdateWallet);
    _setupEventBusListener();
  }

  void _setupEventBusListener() {
    _walletSubscription = _eventBus.fhWalletStream.listen((entity) {
      add(UpdateFhWalletEvent(entity: entity));
    });
  }

  FutureOr<void> _onInitialWallet(
    InitialFhWalletEvent event,
    Emitter<FhWalletState> emit,
  ) {}

  FutureOr<void> _onUpdateWallet(
    UpdateFhWalletEvent event,
    Emitter<FhWalletState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(entity: event.entity));
  }

  @override
  Future<void> close() {
    _walletSubscription?.cancel();
    return super.close();
  }
}
