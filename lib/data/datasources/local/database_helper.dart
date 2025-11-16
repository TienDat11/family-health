import 'dart:io';

import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  final Map<String, Database> _databases = {};

  Future<Database> get database async {
    return _getDatabaseForUser(_sanitizeUserId(null));
  }

  Future<Database> databaseForUser(String? userId) async {
    return _getDatabaseForUser(_sanitizeUserId(userId));
  }

  String _sanitizeUserId(String? userId) {
    final raw = (userId == null || userId.trim().isEmpty) ? 'anonymous' : userId.trim();
    return raw.replaceAll(RegExp(r'[^A-Za-z0-9_\-]'), '_');
  }

  Future<Database> _getDatabaseForUser(String userKey) async {
    if (_databases.containsKey(userKey)) return _databases[userKey]!;
    final dbPath = await getDatabasesPath();
    final db = await openDatabase(
      join(dbPath, 'cart_$userKey.db'),
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
      version: 3,
    );
    _databases[userKey] = db;
    return db;
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE Cart (
      id TEXT PRIMARY KEY,
      serviceId TEXT NOT NULL,
      title TEXT NOT NULL,
      thumbnail TEXT,
      usageTime INTEGER,
      type TEXT NOT NULL
    )
    ''');

    await db.execute('''
    CREATE TABLE Surcharge (
      id TEXT PRIMARY KEY,
      cartId TEXT,
      type TEXT,
      f TEXT,
      t TEXT,
      price INTEGER,
      FOREIGN KEY (cartId) REFERENCES Cart (id) ON DELETE CASCADE
    )
    ''');

    await db.execute('''
    CREATE TABLE CartItem (
      id TEXT PRIMARY KEY,
      cartId TEXT,
      thumbnail TEXT,
      title TEXT NOT NULL,
      price INTEGER,
      discount INTEGER,
      numberUse INTEGER,
      giveMore INTEGER,
      isSelected INTEGER,
      FOREIGN KEY (cartId) REFERENCES Cart (id) ON DELETE CASCADE
    )
    ''');

    await db.execute('''
    CREATE TABLE CartItemOption (
      uuid TEXT PRIMARY KEY,
      id TEXT,
      itemId TEXT,
      title TEXT NOT NULL,
      price INTEGER NOT NULL,
      discount INTEGER,
      numOfOption INTEGER,
      timeSurcharge INTEGER,
      distanceSurcharge INTEGER,
      isSelected INTEGER,
      date TEXT,
      time TEXT,
      FOREIGN KEY (itemId) REFERENCES CartItem (id) ON DELETE CASCADE
    )
    ''');

    await db.execute('''
    CREATE TABLE Technician (
      id TEXT NOT NULL,
      optionUuid TEXT NOT NULL,
      name TEXT NOT NULL,
      thumbnail TEXT,
      PRIMARY KEY (id, optionUuid)
    )
    ''');
  }

  Future<void> legacyClaimFromOldDefaultDb({required String userId}) async {
    final dbPath = await getDatabasesPath();
    final oldPath = join(dbPath, 'cart.db');
    final userKey = _sanitizeUserId(userId);
    final targetPath = join(dbPath, 'cart_${userKey}.db');

    final oldExists = await databaseFactory.databaseExists(oldPath);
    if (!oldExists) return;

    final targetExists = await databaseFactory.databaseExists(targetPath);

    if (!targetExists) {
      try {
        await File(oldPath).rename(targetPath);
        return;
      } catch (e) {
        await _copyRowsAndDeleteOld(oldPath, userId);
        return;
      }
    }

    await _copyRowsAndDeleteOld(oldPath, userId);
  }

  Future<void> _copyRowsAndDeleteOld(String oldPath, String userId) async {
    final oldDb = await openDatabase(
      oldPath,
      version: 3,
      onCreate: _createDB,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
    final newDb = await databaseForUser(userId);

    try {
      final carts = await oldDb.query('Cart');
      await newDb.transaction((txn) async {
        for (final cartMap in carts) {
          final cartId = cartMap['id'] as String;
          final exists = await txn.query('Cart', where: 'id = ?', whereArgs: [cartId]);
          if (exists.isNotEmpty) {
            continue;
          }
          await txn.insert('Cart', cartMap, conflictAlgorithm: ConflictAlgorithm.ignore);

          final items = await oldDb.query('CartItem', where: 'cartId = ?', whereArgs: [cartId]);
          for (final itemMap in items) {
            await txn.insert('CartItem', itemMap, conflictAlgorithm: ConflictAlgorithm.ignore);

            final options = await oldDb.query('CartItemOption', where: 'itemId = ?', whereArgs: [itemMap['id']]);
            for (final optionMap in options) {
              await txn.insert('CartItemOption', optionMap, conflictAlgorithm: ConflictAlgorithm.ignore);

              final techs = await oldDb.query('Technician', where: 'optionUuid = ?', whereArgs: [optionMap['uuid']]);
              for (final techMap in techs) {
                await txn.insert('Technician', techMap, conflictAlgorithm: ConflictAlgorithm.ignore);
              }
            }
          }

          final surcharges = await oldDb.query('Surcharge', where: 'cartId = ?', whereArgs: [cartId]);
          for (final sMap in surcharges) {
            await txn.insert('Surcharge', sMap, conflictAlgorithm: ConflictAlgorithm.ignore);
          }
        }
      });
    } finally {
      await oldDb.close();
      try {
        await databaseFactory.deleteDatabase(oldPath);
      } catch (_) {}
    }
  }

  Future<void> clearCartBeforeDate(DateTime cutoff, {required String userId}) async {
    final db = await databaseForUser(userId);
    final cutoffIso = cutoff.toIso8601String();
    await db.transaction((txn) async {
      await txn.delete(
        'Technician',
        where:
            'optionUuid IN (SELECT uuid FROM CartItemOption WHERE date IS NOT NULL AND date <= ?)',
        whereArgs: [cutoffIso],
      );

      await txn.delete(
        'CartItemOption',
        where: 'date IS NOT NULL AND date <= ?',
        whereArgs: [cutoffIso],
      );

      await txn.delete(
        'CartItem',
        where:
            'NOT EXISTS (SELECT 1 FROM CartItemOption o WHERE o.itemId = CartItem.id)',
      );

      final emptyCarts = await txn.rawQuery(
          'SELECT id FROM Cart WHERE NOT EXISTS (SELECT 1 FROM CartItem i WHERE i.cartId = Cart.id)');
      for (final row in emptyCarts) {
        final cartId = row['id'] as String;
        await txn.delete('Surcharge', where: 'cartId = ?', whereArgs: [cartId]);
        await txn.delete('Cart', where: 'id = ?', whereArgs: [cartId]);
      }
    });
  }

  Future close() async {
    for (final db in _databases.values) {
      await db.close();
    }
    _databases.clear();
  }

  Future<void> resetDatabase({required String userId}) async {
    final dbPath = await getDatabasesPath();
    final userKey = _sanitizeUserId(userId);
    final dbFile = join(dbPath, 'cart_$userKey.db');
    await databaseFactory.deleteDatabase(dbFile);
    _databases.remove(userKey);
  }

  Future<void> insertCart(CartEntity cart, {required String userId}) async {
    final db = await databaseForUser(userId);
    LogUtils.methodIn();
    await db.transaction((txn) async {
      await txn.insert(
        'Cart',
        {
          'id': cart.id,
          'serviceId': cart.serviceId,
          'title': cart.title,
          'thumbnail': cart.thumbnail,
          'usageTime': cart.usageTime,
          'type': cart.type.value,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );

      for (var surcharge in cart.surcharges) {
        await txn.insert(
          'Surcharge',
          {
            'id': surcharge.id,
            'cartId': cart.id,
            'type': surcharge.type?.value,
            'f': surcharge.from,
            't': surcharge.to,
            'price': surcharge.price,
          },
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      }

      for (var item in cart.items) {
        await txn.insert(
          'CartItem',
          {
            'id': item.id,
            'cartId': cart.id,
            'thumbnail': item.thumbnail,
            'title': item.title,
            'price': item.price,
            'discount': item.discount,
            'numberUse': item.numberUse,
            'giveMore': item.giveMore,
            'isSelected': item.isSelected ? 1 : 0,
          },
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );

        for (CartItemOptionEntity option in item.selectedOptions) {
          await txn.insert(
            'CartItemOption',
            {
              'id': option.id,
              'uuid': option.uuid,
              'itemId': item.id,
              'title': option.title,
              'price': option.price,
              'discount': option.discount,
              'numOfOption': option.numOfOption,
              'date': option.date?.toIso8601String(),
              'time': option.time,
              'timeSurcharge': option.timeSurcharge,
              'distanceSurcharge': option.distanceSurcharge,
              'isSelected': option.isSelected ? 1 : 0,
            },
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );

          if (option.technicians != null && option.technicians!.isNotEmpty) {
            for (final etd in option.technicians!) {
              await txn.insert(
                'Technician',
                {
                  'id': etd.technician.id,
                  'optionUuid': option.uuid,
                  'name': etd.technician.name,
                  'thumbnail': etd.technician.thumbnail,
                },
                conflictAlgorithm: ConflictAlgorithm.ignore,
              );
            }
          }
        }
      }
    });
  }

  Future<void> updateCart(CartEntity cart, {required String userId}) async {
    final db = await databaseForUser(userId);
    LogUtils.methodIn();
    await db.transaction((txn) async {
      await txn.update(
        'Cart',
        {
          'title': cart.title,
          'thumbnail': cart.thumbnail,
          'usageTime': cart.usageTime,
          'type': cart.type.value,
        },
        where: 'id = ?',
        whereArgs: [cart.id],
      );

      await txn.delete('Surcharge', where: 'cartId = ?', whereArgs: [cart.id]);
      for (var surcharge in cart.surcharges) {
        await txn.insert(
          'Surcharge',
          {
            'id': surcharge.id,
            'cartId': cart.id,
            'type': surcharge.type?.value,
            'f': surcharge.from,
            't': surcharge.to,
            'price': surcharge.price,
          },
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      }

      await txn.delete(
        'CartItemOption',
        where: 'itemId IN (SELECT id FROM CartItem WHERE cartId = ?)',
        whereArgs: [cart.id],
      );
      await txn.delete('Technician', where: 'optionUuid IN (SELECT uuid FROM CartItemOption WHERE itemId IN (SELECT id FROM CartItem WHERE cartId = ?))', whereArgs: [cart.id]);
      await txn.delete('CartItem', where: 'cartId = ?', whereArgs: [cart.id]);

      for (var item in cart.items) {
        await txn.insert(
          'CartItem',
          {
            'id': item.id,
            'cartId': cart.id,
            'thumbnail': item.thumbnail,
            'title': item.title,
            'price': item.price,
            'discount': item.discount,
            'numberUse': item.numberUse,
            'giveMore': item.giveMore,
            'isSelected': item.isSelected ? 1 : 0,
          },
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );

        for (CartItemOptionEntity option in item.selectedOptions) {
          await txn.insert(
            'CartItemOption',
            {
              'id': option.id,
              'uuid': option.uuid,
              'itemId': item.id,
              'title': option.title,
              'price': option.price,
              'discount': option.discount,
              'numOfOption': option.numOfOption,
              'date': option.date?.toIso8601String(),
              'time': option.time,
              'timeSurcharge': option.timeSurcharge,
              'distanceSurcharge': option.distanceSurcharge,
              'isSelected': option.isSelected ? 1 : 0,
            },
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );

          if (option.technicians != null && option.technicians!.isNotEmpty) {
            for (final etd in option.technicians!) {
              await txn.insert(
                'Technician',
                {
                  'id': etd.technician.id,
                  'optionUuid': option.uuid,
                  'name': etd.technician.name,
                  'thumbnail': etd.technician.thumbnail,
                },
                conflictAlgorithm: ConflictAlgorithm.ignore,
              );
            }
          }
        }
      }
    });
  }

  Future<void> deleteCart(String cartId, {required String userId}) async {
    final db = await databaseForUser(userId);
    await db.transaction((txn) async {
      await txn.delete(
        'CartItemOption',
        where: 'itemId IN (SELECT id FROM CartItem WHERE cartId = ?)',
        whereArgs: [cartId],
      );
      await txn.delete(
        'Technician',
        where:
        'optionUuid IN (SELECT o.uuid FROM CartItemOption o INNER JOIN CartItem i ON o.itemId = i.id WHERE i.cartId = ?)',
        whereArgs: [cartId],
      );
      await txn.delete(
        'CartItem',
        where: 'cartId = ?',
        whereArgs: [cartId],
      );
      await txn.delete(
        'Surcharge',
        where: 'cartId = ?',
        whereArgs: [cartId],
      );
      await txn.delete(
        'Cart',
        where: 'id = ?',
        whereArgs: [cartId],
      );
    });
  }

  Future<void> deleteCartItem(
    String cartId,
    String cartItemId,
    String optionUuid,
    {required String userId}
  ) async {
    final db = await databaseForUser(userId);
    await db.transaction((txn) async {
      await txn.delete(
        'CartItemOption',
        where: 'uuid = ?',
        whereArgs: [optionUuid],
      );
      await txn.delete(
        'Technician',
        where: 'optionUuid = ?',
        whereArgs: [optionUuid],
      );
      final remainingCartItems = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM CartItemOption WHERE itemId = ?',
        [cartItemId],
      );
      final cartItemCount = Sqflite.firstIntValue(remainingCartItems) ?? 0;
      if (cartItemCount == 0) {
        await txn.delete(
          'CartItem',
          where: 'id = ?',
          whereArgs: [cartItemId],
        );
      }
      final remainingItems = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM CartItem WHERE cartId = ?',
        [cartId],
      );
      final count = Sqflite.firstIntValue(remainingItems) ?? 0;
      if (count == 0) {
        await txn.delete(
          'Surcharge',
          where: 'cartId = ?',
          whereArgs: [cartId],
        );
        await txn.delete(
          'Cart',
          where: 'id = ?',
          whereArgs: [cartId],
        );
      }
    });
  }

  Future<List<CartEntity>> getEntities({required String userId}) async {
    final db = await databaseForUser(userId);
    final cartMaps = await db.query('Cart');
    List<CartEntity> entities = [];

    for (var cartMap in cartMaps) {
      final cart = CartEntity(
        id: cartMap['id'] as String,
        serviceId: cartMap['serviceId'] as String,
        title: cartMap['title'] as String,
        thumbnail: cartMap['thumbnail'] as String?,
        usageTime: cartMap['usageTime'] as int,
        type: CartType.values.byName(cartMap['type'] as String),
        items: [],
        surcharges: [],
      );

      final cartItemsMap = await db.query(
        'CartItem',
        where: 'cartId = ?',
        whereArgs: [cart.id],
      );

      for (var itemMap in cartItemsMap) {
        final cartItem = CartItemEntity(
          id: itemMap['id'] as String,
          thumbnail: itemMap['thumbnail'] as String?,
          title: itemMap['title'] as String,
          price: (itemMap['price'] as int),
          discount: (itemMap['discount'] as int),
          numberUse: (itemMap['numberUse'] as int),
          giveMore: (itemMap['giveMore'] as int),
          isSelected: (itemMap['isSelected'] == 0 ? false : true),
        );

        final optionsMap = await db.query(
          'CartItemOption',
          where: 'itemId = ?',
          whereArgs: [cartItem.id],
        );

        List<CartItemOptionEntity> options = [];

        for (var optionMap in optionsMap) {
          final techniciansMap = await db.query(
            'Technician',
            where: 'optionUuid = ?',
            whereArgs: [optionMap['uuid']],
          );

          final List<ExpertiseTechnicianDistanceEntity> technicians =
          techniciansMap.map((technicianMap) {
            final tech = TechnicianEntity(
              id: technicianMap['id'] as String,
              name: technicianMap['name'] as String,
              thumbnail: technicianMap['thumbnail'] as String?,
            );
            return ExpertiseTechnicianDistanceEntity(
              id: technicianMap['id'] as String,
              technician: tech,
              updatedAt: DateTime.now(),
              createdAt: DateTime.now(),
              distanceString: 'Không xác định',
              totalComment: 0,
            );
          }).toList();

          options.add(CartItemOptionEntity(
            uuid: optionMap['uuid'] as String,
            id: optionMap['id'] as String,
            title: optionMap['title'] as String,
            price: optionMap['price'] as int,
            discount: optionMap['discount'] as int,
            isSelected: optionMap['isSelected'] == 0 ? false : true,
            numOfOption: optionMap['numOfOption'] as int,
            timeSurcharge: optionMap['timeSurcharge'] as int,
            distanceSurcharge: optionMap['distanceSurcharge'] as int,
            date: (optionMap['date'] != null)
                ? DateTime.tryParse(optionMap['date'] as String)
                : null,
            time: optionMap['time'] as String?,
            technicians: technicians,
          ));
        }

        cartItem.selectedOptions = List.from(options);
        cart.items.add(cartItem);
      }

      final surchargeItemsMap = await db.query(
        'Surcharge',
        where: 'cartId = ?',
        whereArgs: [cart.id],
      );

      for (var itemMap in surchargeItemsMap) {
        final surchargeItem = SurchargeEntity(
          id: itemMap['id'] as String,
          price: (itemMap['price'] as int),
          from: (itemMap['f'] as String),
          to: (itemMap['t'] as String),
          type: (SurchargeType.tryParse(itemMap['type'] as String?)),
        );
        cart.surcharges.add(surchargeItem);
      }

      entities.add(cart);
    }

    return entities..sort((a, b) => a.id.compareTo(b.id));
  }
}

