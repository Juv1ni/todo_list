import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';

class DbService {
  static final DbService _instance = DbService._internal();
  factory DbService() => _instance;
  DbService._internal();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'tasks.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            done INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<TaskModel>> getAll() async {
    final database = await db;
    final rows = await database.query('tasks', orderBy: 'id DESC');
    return rows.map(TaskModel.fromMap).toList();
  }

  Future<void> insert(TaskModel t) async {
    final database = await db;
    await database.insert('tasks', t.toMap());
  }

  Future<void> update(TaskModel t) async {
    final database = await db;
    await database.update(
      'tasks',
      t.toMap(),
      where: 'id = ?',
      whereArgs: [t.id],
    );
  }

  Future<void> delete(int id) async {
    final database = await db;
    await database.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
