import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/jadwal.dart';

class DbService {
  static Database? _db;
  static Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'jadwal.db'),
        version: 1,
        onCreate: (d, v) => d.execute(
            'CREATE TABLE jadwal(id INTEGER PRIMARY KEY AUTOINCREMENT, hari TEXT, mapel TEXT, jam TEXT, guru TEXT, ruang TEXT)'),
      );

  static Future<List<Jadwal>> getAll({String? hari}) async {
    final d = await db;
    final r = hari == null
        ? await d.query('jadwal', orderBy: 'jam')
        : await d.query('jadwal', where: 'hari=?', whereArgs: [hari], orderBy: 'jam');
    return r.map(Jadwal.fromMap).toList();
  }

  static Future<void> insert(Jadwal j) async => (await db).insert('jadwal', j.toMap()..remove('id'));
  static Future<void> update(Jadwal j) async =>
      (await db).update('jadwal', j.toMap(), where: 'id=?', whereArgs: [j.id]);
  static Future<void> delete(int id) async => (await db).delete('jadwal', where: 'id=?', whereArgs: [id]);
}
