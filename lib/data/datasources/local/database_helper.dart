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
      version: 1,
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

    // CartItem Table
    await db.execute('''
    CREATE TABLE CartItem (
      id TEXT PRIMARY KEY,
      cartId TEXT,
      thumbnail TEXT,
      title TEXT NOT NULL,
      numOfOption INTEGER,
      bookingTime TEXT,
      isSelected INTEGER,
      price INTEGER,
      discount INTEGER,
      numberUse INTEGER,
      giveMore INTEGER,
      FOREIGN KEY (cartId) REFERENCES Cart (id) ON DELETE CASCADE
    )
    ''');

    // CartItemOption Table
    await db.execute('''
    CREATE TABLE CartItemOption (
      id TEXT PRIMARY KEY,
      itemId TEXT,
      title TEXT NOT NULL,
      price INTEGER NOT NULL,
      discount INTEGER,
      FOREIGN KEY (itemId) REFERENCES CartItem (id) ON DELETE CASCADE
    )
    ''');

    // Technician Table
    await db.execute('''
    CREATE TABLE Technician (
      id TEXT PRIMARY KEY,
      itemId TEXT,
      name TEXT NOT NULL,
      thumbnail TEXT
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

    // Insert each CartItem associated with this Cart
    for (var item in cart.items) {
      await db.insert(
        'CartItem',
        {
          'id': item.id,
          'cartId': cart.id, // Foreign key linking CartItem to Cart
          'thumbnail': item.thumbnail,
          'title': item.title,
          'numOfOption': item.numOfOption,
          'bookingTime': item.bookingTime?.toIso8601String(),
          'isSelected': item.isSelected ? 1 : 0,
          'price': item.price,
          'discount': item.discount,
          'numberUse': item.numberUse,
          'giveMore': item.giveMore,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // If CartItem has an option, insert or replace it
      if (item.option != null) {
        await db.insert(
          'CartItemOption',
          {
            'id': item.option!.id,
            'itemId': item.id, // Foreign key linking CartItemOption to CartItem
            'title': item.option!.title,
            'price': item.option!.price,
            'discount': item.option!.discount,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      // If Technician has an option, insert or replace it
      if (item.technician != null) {
        await db.insert(
          'Technician',
          {
            'id': item.technician!.id,
            'itemId': item.id, // Foreign key linking CartItemOption to CartItem
            'name': item.technician!.name,
            'thumbnail': item.technician!.thumbnail,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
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
        where: 'itemId IN (SELECT id FROM CartItem WHERE cartId = ?)',
        whereArgs: [cartId],
      );

      // Step 2: Delete CartItems associated with this Cart
      await txn.delete(
        'CartItem',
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

  Future<void> deleteCartItem(String cartId, String cartItemId) async {
    final db = await database;

    // Begin a transaction to ensure all deletions occur together
    await db.transaction((txn) async {
      // Step 1: Delete CartItemOptions associated with CartItems in this Cart
      await txn.delete(
        'CartItemOption',
        where: 'itemId = ?',
        whereArgs: [cartItemId],
      );
      // Step 1.1: Delete Technician associated with CartItems in this Cart
      await txn.delete(
        'Technician',
        where: 'itemId = ?',
        whereArgs: [cartItemId],
      );

      // Step 2: Delete CartItems associated with this Cart
      await txn.delete(
        'CartItem',
        where: 'id = ?',
        whereArgs: [cartItemId],
      );

      // Step 3: Check if there are any CartItems left in the Cart
      final remainingItems = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM CartItem WHERE cartId = ?',
        [cartId],
      );

      // Extract the count of remaining CartItems
      final count = Sqflite.firstIntValue(remainingItems) ?? 0;

      // Step 4: If no items remain, delete the Cart
      if (count == 0) {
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
          numOfOption: itemMap['numOfOption'] as int,
          bookingTime: itemMap['bookingTime'] != null
              ? DateTime.parse(itemMap['bookingTime'] as String)
              : null,
          isSelected: (itemMap['isSelected'] as int) == 1,
          price: (itemMap['price'] as int),
          discount: (itemMap['discount'] as int),
          numberUse: (itemMap['numberUse'] as int),
          giveMore: (itemMap['giveMore'] as int),
        );

        // Get CartItemOptions for each CartItem
        final optionsMap = await db.query(
          'CartItemOption',
          where: 'itemId = ?',
          whereArgs: [cartItem.id],
        );

        // Assign option if available
        cartItem.option = optionsMap.isNotEmpty
            ? CartItemOptionEntity(
                id: optionsMap.first['id'] as String,
                title: optionsMap.first['title'] as String,
                price: optionsMap.first['price'] as int,
                discount: optionsMap.first['discount'] as int,
              )
            : null;

        // Get CartItemOptions for each CartItem
        final technicianMap = await db.query(
          'Technician',
          where: 'itemId = ?',
          whereArgs: [cartItem.id],
        );

        // Assign option if available
        cartItem.technician = technicianMap.isNotEmpty
            ? TechnicianEntity(
                id: technicianMap.first['id'] as String,
                name: technicianMap.first['name'] as String,
                thumbnail: technicianMap.first['thumbnail'] as String?,
              )
            : null;

        // Add cartItem to cart's items list
        cart.items.add(cartItem);
      }

      // Add the fully loaded cart to the list
      entities.add(cart);
    }

    return entities..sort((a, b) => a.id.compareTo(b.id));
  }
}
