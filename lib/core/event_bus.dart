import 'dart:async';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class EventBus {
  static final EventBus _instance = EventBus._internal();
  factory EventBus() => _instance;
  EventBus._internal();

  final _fhWalletController = StreamController<FhWalletEntity>.broadcast();

  Stream<FhWalletEntity> get fhWalletStream => _fhWalletController.stream;

  void emitFhWalletUpdate(FhWalletEntity entity) {
    LogUtils.methodIn();
    _fhWalletController.add(entity);
  }

  void dispose() {
    _fhWalletController.close();
  }
}
