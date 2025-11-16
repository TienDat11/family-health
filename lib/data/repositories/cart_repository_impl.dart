import 'package:glasses/data/datasources/local/database_helper.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:uuid/uuid.dart';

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
      // Reset database to apply new logic
      await db.resetDatabase(userId: uid);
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
    final uid = storage.getProfileId() ?? '';
    final existingIndex = _entities.indexWhere((e) =>
      e.title == entity.title &&
      e.items.length == entity.items.length &&
      e.items.every((item) => entity.items.any((newItem) =>
        newItem.title == item.title &&
        newItem.selectedOptions.length == item.selectedOptions.length
      ))
    );
    if (existingIndex != -1) {
      // Update existing cart and move to top
      final existing = _entities[existingIndex];
      final updatedCart = CartEntity(
        id: existing.id,
        serviceId: existing.serviceId,
        title: entity.title,
        thumbnail: entity.thumbnail,
        type: entity.type,
        items: entity.items,
        surcharges: entity.surcharges,
        usageTime: entity.usageTime,
        orderMonthComboId: entity.orderMonthComboId,
        comboOptionMaxById: entity.comboOptionMaxById,
      );
      await db.updateCart(updatedCart, userId: uid);
      _entities = await db.getEntities(userId: uid);
      // Move to top
      final updated = _entities.removeAt(_entities.indexWhere((e) => e.id == existing.id));
      _entities.insert(0, updated);
    } else {
      // Create new
      final newCart = CartEntity(
        id: const Uuid().v4(),
        serviceId: entity.serviceId,
        title: entity.title,
        thumbnail: entity.thumbnail,
        type: entity.type,
        items: entity.items,
        surcharges: entity.surcharges,
        usageTime: entity.usageTime,
        orderMonthComboId: entity.orderMonthComboId,
        comboOptionMaxById: entity.comboOptionMaxById,
      );
      await db.insertCart(newCart, userId: uid);
      _entities = await db.getEntities(userId: uid);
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
      await db.updateCart(entity, userId: uid);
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
