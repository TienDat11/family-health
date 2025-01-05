import 'package:glasses/domain/entities/cart_entity.dart';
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
    // Cart Table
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

    // CartItem Table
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

    // CartItemOption Table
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

    // Technician Table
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

    // Insert each Surcharge associated with this Cart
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

    // Insert each CartItem associated with this Cart
    for (var item in cart.items) {
      await db.insert(
        'CartItem',
        {
          'id': item.id,
          'cartId': cart.id, // Foreign key linking CartItem to Cart
          'thumbnail': item.thumbnail,
          'title': item.title,
          // COMBO
          'price': item.price,
          'discount': item.discount,
          'numberUse': item.numberUse,
          'giveMore': item.giveMore,
          'isSelected': item.isSelected ? 1 : 0,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // If CartItem has an option, insert or replace it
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

        // If Technician has an option, insert or replace it
        if (option.technicians != null && option.technicians!.isNotEmpty) {
          for (TechnicianEntity technician in option.technicians!) {
            print("[INSERT] :: technician:: ${technician.toJson()}");
            await db.insert(
              'Technician',
              {
                'id': technician.id,
                'optionUuid': option.uuid,
                'name': technician.name,
                'thumbnail': technician.thumbnail,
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

    // Begin a transaction to ensure all deletions occur together
    await db.transaction((txn) async {
      // Step 1: Delete CartItemOptions associated with CartItems in this Cart
      await txn.delete(
        'CartItemOption',
        where: 'itemId IN (SELECT id FROM CartItem WHERE cartId = ?)',
        whereArgs: [cartId],
      );
      // Step 1.1: Delete Technician associated with CartItems in this Cart
      await txn.delete(
        'Technician',
        where:
            'optionUuid IN (SELECT o.uuid FROM CartItemOption o INNER JOIN CartItem i ON o.itemId = i.id WHERE i.cartId = ?)',
        whereArgs: [cartId],
      );
      // Step 2.1: Delete CartItems associated with this Cart
      await txn.delete(
        'CartItem',
        where: 'cartId = ?',
        whereArgs: [cartId],
      );
      // Step 2.2: Delete Surcharge associated with this Cart
      await txn.delete(
        'Surcharge',
        where: 'cartId = ?',
        whereArgs: [cartId],
      );

      // Step 3: Delete the Cart itself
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

    // Begin a transaction to ensure all deletions occur together
    await db.transaction((txn) async {
      // Step 1: Delete CartItemOptions associated with CartItems in this Cart
      await txn.delete(
        'CartItemOption',
        where: 'uuid = ?',
        whereArgs: [optionUuid],
      );
      // Step 1.1: Delete Technician associated with CartItems in this Cart
      await txn.delete(
        'Technician',
        where: 'optionUuid = ?',
        whereArgs: [optionUuid],
      );

      // Step 2: Delete CartItems associated with this Cart
      final remainingCartItems = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM CartItemOption WHERE itemId = ?',
        [cartItemId],
      );
      // Extract the count of remaining CartItems
      final cartItemCount = Sqflite.firstIntValue(remainingCartItems) ?? 0;

      if (cartItemCount == 0) {
        await txn.delete(
          'CartItem',
          where: 'id = ?',
          whereArgs: [cartItemId],
        );
      }

      // Step 3: Check if there are any CartItems left in the Cart
      final remainingItems = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM CartItem WHERE cartId = ?',
        [cartId],
      );

      // Extract the count of remaining CartItems
      final count = Sqflite.firstIntValue(remainingItems) ?? 0;

      // Step 4: If no items remain, delete the Cart
      if (count == 0) {
        // Step 2.2: Delete Surcharge associated with this Cart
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
    // Get all carts
    final cartMaps = await db.query('Cart');
    List<CartEntity> entities = [];

    for (var cartMap in cartMaps) {
      // Parse each cart entity
      final cart = CartEntity(
        id: cartMap['id'] as String,
        title: cartMap['title'] as String,
        thumbnail: cartMap['thumbnail'] as String?,
        usageTime: cartMap['usageTime'] as int,
        type: CartType.values.byName(cartMap['type'] as String),
        items: [],
        surcharges: [],
      );
      // Get CartItems for this cart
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
          // COMBO
          price: (itemMap['price'] as int),
          discount: (itemMap['discount'] as int),
          numberUse: (itemMap['numberUse'] as int),
          giveMore: (itemMap['giveMore'] as int),
          isSelected: (itemMap['isSelected'] == 0 ? false : true),
        );
        // Get CartItemOptions for each CartItem
        final optionsMap = await db.query(
          'CartItemOption',
          where: 'itemId = ?',
          whereArgs: [cartItem.id],
        );
        // Assign option if available
        List<CartItemOptionEntity> options = [];

        for (var optionMap in optionsMap) {
          // Get CartItemOptions for each CartItem
          final techniciansMap = await db.query(
            'Technician',
            where: 'optionUuid = ?',
            whereArgs: [optionMap['uuid']],
          );
          print("uuid::: ${optionMap['uuid']}");
          print("techniciansMap::: $techniciansMap");
          final technicians = (techniciansMap).map((technicianMap) {
            return TechnicianEntity(
              id: technicianMap['id'] as String,
              name: technicianMap['name'] as String,
              thumbnail: technicianMap['thumbnail'] as String?,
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
        // Add cartItem to cart's items list
        cartItem.selectedOptions = List.from(options);
        // Add cartItem to cart's items list
        cart.items.add(cartItem);
      }

      // Get Surcharge for this cart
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
      // Add the fully loaded cart to the list
      entities.add(cart);
    }

    return entities..sort((a, b) => a.id.compareTo(b.id));
  }
}
