import 'package:path/path.dart';
import 'package:southsea_cinema/models/order_record.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class CinemaDatabase {
  CinemaDatabase._internal();

  static final CinemaDatabase instance = CinemaDatabase._internal();

  static Database? _database;
  
  final List<OrderRecord> _webOrders = [];

  void setDatabase(Database? db) {
    _database = db;
  }

  Future<Database> get database async {
    final Database? cachedDatabase = _database;
    if (cachedDatabase != null) {
      return cachedDatabase;
    }
    final Database db = await _initDB('cinema_data.db');
    _database = db;
    return db;
  }

  Future<Database> _initDB(String fileName) async {
    final String folder = await getDatabasesPath();
    final String filePath = join(folder, fileName);
    final Database db = await openDatabase(
      filePath,
      version: 1,
      onCreate: _createDB,
    );
    return db;
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_number INTEGER NOT NULL,
        summary TEXT NOT NULL,
        total REAL NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }
      Future<int> getNextOrderNumber() async {
    if (kIsWeb) {
      return _webOrders.length + 1;
    }
    final Database db = await database;
    final List<Map<String, Object?>> rows =
        await db.rawQuery('SELECT MAX(order_number) AS max_number FROM orders');
    final Object? maxNumber = rows.first['max_number'];
    if (maxNumber == null) {
      return 1;
    }
    return (maxNumber as int) + 1;
  }

  Future<int> insertOrder(OrderRecord order) async {
    if (kIsWeb) {
      _webOrders.add(order);
      return _webOrders.length;
    }
    final Database db = await database;
    return db.insert('orders', order.toMap());
  }

  Future<List<OrderRecord>> getOrders() async {
    if (kIsWeb) {
      return _webOrders.reversed.toList();
    }
    final Database db = await database;
    final List<Map<String, Object?>> rows =
        await db.query('orders', orderBy: 'order_number DESC');
    return rows.map(OrderRecord.fromMap).toList();
  }
}