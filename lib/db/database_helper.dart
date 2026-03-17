// Sebastian Pérez - MATRICULA
// Archivo 2 de 3 con nombre y matrícula visibles en el código.

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/evento.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('eventos911.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE eventos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha TEXT NOT NULL,
        titulo TEXT NOT NULL,
        descripcion TEXT NOT NULL,
        fotoPath TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertarEvento(Evento evento) async {
    final db = await instance.database;
    return await db.insert('eventos', evento.toMap());
  }

  Future<List<Evento>> obtenerEventos() async {
    final db = await instance.database;
    final result = await db.query('eventos', orderBy: 'id DESC');
    return result.map((map) => Evento.fromMap(map)).toList();
  }

  Future<int> actualizarEvento(Evento evento) async {
    final db = await instance.database;
    return await db.update(
      'eventos',
      evento.toMap(),
      where: 'id = ?',
      whereArgs: [evento.id],
    );
  }

  Future<int> eliminarEvento(int id) async {
    final db = await instance.database;
    return await db.delete(
      'eventos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}