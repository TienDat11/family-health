import 'dart:async';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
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

class FavoriteChanged {
  final FavouriteType? type;
  const FavoriteChanged({this.type});
}

class FavoriteEventBus {
  FavoriteEventBus._();
  static final FavoriteEventBus I = FavoriteEventBus._();

  final _ctrl = StreamController<FavoriteChanged>.broadcast();
  Stream<FavoriteChanged> get stream => _ctrl.stream;

  void fire({FavouriteType? type}) => _ctrl.add(FavoriteChanged(type: type));
  void dispose() => _ctrl.close();
}