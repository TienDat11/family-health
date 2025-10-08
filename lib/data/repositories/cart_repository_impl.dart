import 'package:glasses/data/datasources/local/database_helper.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class CartRepositoryImpl extends CartRepository {
  final DatabaseHelper db;
  final StorageRepository storage;

  List<CartEntity> _entities = [];

  CartRepositoryImpl({
    required this.db,
    required this.storage,
  });

  @override
  Future<void> initialize() async {
    try {
      final uid = storage.getProfileId() ?? '';
      await db.legacyClaimFromOldDefaultDb(userId: uid);
      _entities = await db.getEntities(userId: uid);
    } catch (e) {
      _entities = [];
      LogUtils.e(e.toString());
    }
  }

  @override
  Future<void> addToCart(CartEntity entity) async {
    LogUtils.methodIn();
    if (!_entities.map((e) => e.id).contains(entity.id)) {
      final uid = storage.getProfileId() ?? '';
      await db.insertCart(entity, userId: uid);
      _entities = await db.getEntities(userId: uid);
    } else {
      final uid = storage.getProfileId() ?? '';
      await db.deleteCart(entity.id, userId: uid);
      await db.insertCart(entity, userId: uid);
      _entities = await db.getEntities(userId: uid);
      throw Exception();
    }
    LogUtils.methodOut();
  }

  @override
  List<CartEntity> get entities => _entities;

  @override
  Future<void> deleteFromCart(CartEntity entity) async {
    LogUtils.methodIn();
    final idx = _entities.indexWhere((e) => e.id == entity.id);
    if (idx != -1) {
      final uid = storage.getProfileId() ?? '';
      await db.deleteCart(entity.id, userId: uid);
      _entities = await db.getEntities(userId: uid);
    } else {
      throw Exception();
    }

    LogUtils.methodOut();
  }

  @override
  Future<void> clearBeforeDate(DateTime cutoff) async {
    final uid = storage.getProfileId() ?? '';
    await db.clearCartBeforeDate(cutoff, userId: uid);
    _entities = await db.getEntities(userId: uid);
  }

  @override
  Future<void> updateCart(CartEntity entity) async {
    LogUtils.methodIn();
    if (_entities.map((e) => e.id).contains(entity.id)) {
      final uid = storage.getProfileId() ?? '';
      await db.deleteCart(entity.id, userId: uid);
      await db.insertCart(entity, userId: uid);
      _entities = await db.getEntities(userId: uid);
    } else {
      throw Exception();
    }
    LogUtils.methodOut();
  }

  @override
  Future<void> deleteItemFromCart(
    CartEntity entity,
    CartItemEntity cartItemEntity,
    CartItemOptionEntity option,
  ) async {
    LogUtils.methodIn(message: "_entities.length: ${_entities.length}");
    //message: context.entitiesLength(_entities.length ),
    final idx = _entities.indexWhere((e) => e.id == entity.id);
    if (idx != -1 && option.uuid != null) {
      final uid = storage.getProfileId() ?? '';
      await db.deleteCartItem(
        entity.id,
        cartItemEntity.id,
        option.uuid!,
        userId: uid,
      );
      _entities = await db.getEntities(userId: uid);
      LogUtils.e("[After] _entities.length: ${_entities.length}");
    } else {
      throw Exception();
    }
    LogUtils.methodOut();
  }

  @override
  Future<void> deleteComboFromCart(CartEntity entity) async {
    LogUtils.methodIn(message: "_entities.length: ${_entities.length}");
    //message: context.entitiesLength(_entities.length ),
    final idx = _entities.indexWhere((e) => e.id == entity.id);
    if (idx != -1) {
      final uid = storage.getProfileId() ?? '';
      await db.deleteCart(entity.id, userId: uid);
      _entities = await db.getEntities(userId: uid);
      LogUtils.e("[After] _entities.length: ${_entities.length}");
    } else {
      throw Exception();
    }
    LogUtils.methodOut();
  }
}
