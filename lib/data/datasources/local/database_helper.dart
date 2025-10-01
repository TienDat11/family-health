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

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, 'cart.db'),
      onCreate: _createDB,
      version: 3,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE Cart (
      id TEXT PRIMARY KEY,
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

  Future close() async {
    final db = await database;
    db.close();
  }

  Future<void> insertCart(CartEntity cart) async {
    final db = await database;
    LogUtils.methodIn();
    await db.insert(
      'Cart',
      {
        'id': cart.id,
        'title': cart.title,
        'thumbnail': cart.thumbnail,
        'usageTime': cart.usageTime,
        'type': cart.type.value,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (var surcharge in cart.surcharges) {
      await db.insert(
        'Surcharge',
        {
          'id': surcharge.id,
          'cartId': cart.id,
          'type': surcharge.type?.value,
          'f': surcharge.from,
          't': surcharge.to,
          'price': surcharge.price,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    for (var item in cart.items) {
      await db.insert(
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
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      for (CartItemOptionEntity option in item.selectedOptions) {
        await db.insert(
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
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        if (option.technicians != null && option.technicians!.isNotEmpty) {
          for (final etd in option.technicians!) {
            await db.insert(
              'Technician',
              {
                'id': etd.id,
                'optionUuid': option.uuid,
                'name': etd.technician.name,
                'thumbnail': etd.technician.thumbnail,
              },
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
          }
        }
      }
    }
  }

  Future<void> deleteCart(String cartId) async {
    final db = await database;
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
      ) async {
    final db = await database;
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

  Future<List<CartEntity>> getEntities() async {
    final db = await database;
    final cartMaps = await db.query('Cart');
    List<CartEntity> entities = [];

    for (var cartMap in cartMaps) {
      final cart = CartEntity(
        id: cartMap['id'] as String,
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
