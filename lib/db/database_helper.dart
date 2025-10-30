import 'package:flutter_project/model/kue_model.dart';
import 'package:flutter_project/model/transaksi_model.dart';
import 'package:flutter_project/model/user_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('data_pelanggan.db');
    return _database!;
  }

  Future<Database> _initDB(String path) async {
    final dbPath = await getDatabasesPath();
    final pathToDb = join(dbPath, path);

    return await openDatabase(pathToDb, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    const String tableSql2 = '''
    CREATE TABLE user (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      email TEXT UNIQUE NOT NULL,
      phone TEXT NOT NULL,
      isAdmin INTEGER NOT NULL DEFAULT 0,
      password TEXT NOT NULL
    );
    ''';
    await db.execute(tableSql2);

    const String tableSql3 = '''
    CREATE TABLE kue (
      idkue INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      price REAL NOT NULL
    );
    ''';
    await db.execute(tableSql3);

    const String tableSql4 = '''
      CREATE TABLE transaksi (
        idtransak INTEGER PRIMARY KEY AUTOINCREMENT,
        idkue INT NOT NULL,
        idpel INT NOT NULL,
        quantity INT NOT NULL,
        tanggal TEXT NOT NULL,
        status TEXT NOT NULL,
        totalprice REAL NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        FOREIGN KEY (idkue) REFERENCES kue(idkue),
        FOREIGN KEY (idpel) REFERENCES user(id)
      );
    ''';
    await db.execute(tableSql4);

    await db.insert('user', {
      'name': 'Admin Bakerie',
      'email': 'admin@bakerie.com',
      'phone': '08123456789',
      'isAdmin': 1,
      'password': "admin123",
    });
  }

  Future<int> registerUser(UserModel user) async {
    final db = await instance.database;

    // cek email sudah terdaftar atau belum
    final existingUser = await db.query(
      'user',
      where: 'email = ?',
      whereArgs: [user.email],
    );

    if (existingUser.isNotEmpty) {
      throw Exception('Email sudah terdaftar.');
    }

    return await db.insert('user', user.toMap());
  }

  Future<UserModel?> loginUser(String email, String password) async {
    final db = await instance.database;

    final result = await db.query(
      'user',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }
    return null;
  }

  Future<List<KueModel>> getAllKue() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('kue');

    return List.generate(maps.length, (i) {
      return KueModel.fromMap(maps[i]);
    });
  }

  Future<int> insertTransaksi(TransaksiModel transaksi) async {
    final db = await database;
    return await db.insert('transaksi', transaksi.toMap());
  }

  Future<List<TransaksiModel>> getAllTransaksi() async {
    final db = await database;
    final result = await db.query('transaksi');
    return result.map((e) => TransaksiModel.fromMap(e)).toList();
  }

  Future<List<TransaksiModel>> getTransaksiByUser(int idpel) async {
    final db = await database;
    final result = await db.query(
      'transaksi',
      where: 'idpel = ?',
      whereArgs: [idpel],
    );
    return result.map((e) => TransaksiModel.fromMap(e)).toList();
  }

  Future<int> updateStatusTransaksi(int idtransak, String status) async {
    final db = await database;
    return await db.update(
      'transaksi',
      {'status': status},
      where: 'idtransak = ?',
      whereArgs: [idtransak],
    );
  }


}
