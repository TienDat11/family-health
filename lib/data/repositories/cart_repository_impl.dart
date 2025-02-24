import 'package:glasses/data/datasources/local/database_helper.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class CartRepositoryImpl extends CartRepository {
  final DatabaseHelper db;

  List<CartEntity> _entities = [];

  CartRepositoryImpl({
    required this.db,
  });

  @override
  Future<void> initialize() async {
    try {
      _entities = await db.getEntities();
    } catch (e) {
      _entities = [];
      LogUtils.e(e.toString());
    }
  }

  @override
  Future<void> addToCart(CartEntity entity) async {
    LogUtils.methodIn();
    if (!_entities.map((e) => e.id).contains(entity.id)) {
      await db.insertCart(entity);
      _entities = await db.getEntities();
    } else {
      await db.deleteCart(entity.id);
      await db.insertCart(entity);
      _entities = await db.getEntities();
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
      await db.deleteCart(entity.id);
      _entities = await db.getEntities();
    } else {
      throw Exception();
    }

    LogUtils.methodOut();
  }

  @override
  Future<void> updateCart(CartEntity entity) async {
    LogUtils.methodIn();
    if (_entities.map((e) => e.id).contains(entity.id)) {
      await db.deleteCart(entity.id);
      await db.insertCart(entity);
      _entities = await db.getEntities();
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
      await db.deleteCartItem(
        entity.id,
        cartItemEntity.id,
        option.uuid!,
      );
      _entities = await db.getEntities();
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
      await db.deleteCart(entity.id);
      _entities = await db.getEntities();
      LogUtils.e("[After] _entities.length: ${_entities.length}");
    } else {
      throw Exception();
    }
    LogUtils.methodOut();
  }
}
