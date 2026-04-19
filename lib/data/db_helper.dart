import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/production_item.dart';
import '../models/stock_item.dart';

class DbHelper {
  DbHelper._();
  static final DbHelper instance = DbHelper._();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'aftem_cam_mobile.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE stock(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            glass_type TEXT NOT NULL,
            width_mm REAL NOT NULL DEFAULT 0,
            height_mm REAL NOT NULL DEFAULT 0,
            qty INTEGER NOT NULL DEFAULT 0,
            m2 REAL NOT NULL DEFAULT 0,
            kg REAL NOT NULL DEFAULT 0,
            pallet_no TEXT DEFAULT '',
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE production_tracking(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            item_type TEXT NOT NULL,
            source_id INTEGER NOT NULL,
            source_no TEXT NOT NULL DEFAULT '',
            customer TEXT DEFAULT '',
            project TEXT DEFAULT '',
            route_steps TEXT DEFAULT '',
            current_step_index INTEGER NOT NULL DEFAULT 0,
            total_qty INTEGER NOT NULL DEFAULT 0,
            total_m2 REAL NOT NULL DEFAULT 0,
            stage TEXT NOT NULL DEFAULT 'Kesim',
            status TEXT NOT NULL DEFAULT 'in_progress',
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
          )
        ''');
      },
      onOpen: (db) async {
        final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM stock')) ?? 0;
        if (count == 0) {
          await _seed(db);
        }
      },
    );
  }

  Future<void> _seed(Database db) async {
    final now = DateTime.now().toIso8601String();
    await db.insert('stock', {
      'glass_type': '4 MM DC',
      'width_mm': 1200,
      'height_mm': 1500,
      'qty': 24,
      'm2': 43.2,
      'kg': 432.0,
      'pallet_no': 'P-01',
      'created_at': now,
    });
    await db.insert('stock', {
      'glass_type': 'ISI CAM 4+16+4',
      'width_mm': 1500,
      'height_mm': 2000,
      'qty': 12,
      'm2': 36.0,
      'kg': 720.0,
      'pallet_no': 'P-02',
      'created_at': now,
    });
    await db.insert('production_tracking', {
      'item_type': 'Siparis',
      'source_id': 1,
      'source_no': 'U-2026-001',
      'customer': 'Yilmaz Insaat',
      'project': 'A Blok',
      'route_steps': 'Kesim>Rodaj>Yikama>Montaj>Sevke Hazir',
      'current_step_index': 0,
      'total_qty': 18,
      'total_m2': 54.0,
      'stage': 'Kesim',
      'status': 'in_progress',
      'created_at': now,
      'updated_at': now,
    });
  }

  Future<List<StockItem>> getStocks() async {
    final database = await db;
    final rows = await database.query('stock', orderBy: 'id DESC');
    return rows.map(StockItem.fromMap).toList();
  }

  Future<int> insertStock(StockItem item) async {
    final database = await db;
    return database.insert('stock', item.toMap()..remove('id'));
  }

  Future<int> updateStock(StockItem item) async {
    final database = await db;
    return database.update('stock', item.toMap()..remove('id'), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<int> deleteStock(int id) async {
    final database = await db;
    return database.delete('stock', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<ProductionItem>> getProductionItems() async {
    final database = await db;
    final rows = await database.query('production_tracking', orderBy: 'updated_at DESC');
    return rows.map(ProductionItem.fromMap).toList();
  }

  Future<int> insertProduction(ProductionItem item) async {
    final database = await db;
    return database.insert('production_tracking', item.toMap()..remove('id'));
  }

  Future<int> updateProduction(ProductionItem item) async {
    final database = await db;
    return database.update('production_tracking', item.toMap()..remove('id'), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<void> advanceProduction(ProductionItem item) async {
    final database = await db;
    final steps = item.routeSteps.split('>').where((e) => e.trim().isNotEmpty).map((e) => e.trim()).toList();
    if (steps.isEmpty) return;
    final nextIndex = item.currentStepIndex + 1;
    final completed = nextIndex >= steps.length;
    final stage = completed ? steps.last : steps[nextIndex];
    await database.update(
      'production_tracking',
      {
        'current_step_index': completed ? steps.length - 1 : nextIndex,
        'stage': stage,
        'status': completed ? 'completed' : 'in_progress',
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }
}
