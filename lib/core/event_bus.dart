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
  final FavouriteType type;
  final String targetId;
  final bool isFavorite;
  const FavoriteChanged(
      {required this.type, required this.targetId, required this.isFavorite});
}

class FavoriteEventBus {
  FavoriteEventBus._();
  static final FavoriteEventBus I = FavoriteEventBus._();

  final StreamController<FavoriteChanged> _controller =
      StreamController<FavoriteChanged>.broadcast();

  Stream<FavoriteChanged> get stream => _controller.stream;

  void fire(
      {required FavouriteType type,
      required String targetId,
      required bool isFavorite}) {
    _controller.add(FavoriteChanged(
        type: type, targetId: targetId, isFavorite: isFavorite));
  }
}
