import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/jadwal.dart';

class DbService {
  static Database? _db;

  // Guru pengampu tiap mata pelajaran
  static const _guru = {
    'KIK': 'Ibu Sarah',
    'PBTGM': 'Bapak Debi',
    'PABP': 'Bapak Rian',
    'PPB': 'Bapak Rama',
    'PEWEB': 'Bapak Duduh',
    'B. INDO': 'Ibu Dede',
    'MTK': 'Ibu Widia',
    'B. ING': 'Miss Dinda',
    'B. JEP': 'Ibu Winda',
    'BASDAT': 'Bapak Agi',
    'DMI': 'Ibu Nanda',
    'PKN': 'Ibu Tuti',
    'BD': 'Ibu Kiki',
  };

  // Jadwal awal kelas XII PPLG 1: [hari, mapel, jam]
  static const _awal = [
    ['Senin', 'KIK', '06.30 - 07.50'],
    ['Senin', 'PBTGM', '07.50 - 09.10'],
    ['Senin', 'PABP', '09.10 - 10.30'],
    ['Senin', 'PPB', '11.00 - 12.20'],
    ['Senin', 'PEWEB', '12.20 - 13.40'],
    ['Selasa', 'B. INDO', '06.30 - 08.30'],
    ['Selasa', 'PEWEB', '08.30 - 09.50'],
    ['Selasa', 'MTK', '09.50 - 12.20'],
    ['Selasa', 'KIK', '12.20 - 13.40'],
    ['Rabu', 'B. ING', '06.30 - 07.50'],
    ['Rabu', 'B. JEP', '07.50 - 09.10'],
    ['Rabu', 'KIK', '09.10 - 10.30'],
    ['Rabu', 'PEWEB', '11.00 - 12.20'],
    ['Rabu', 'BASDAT', '12.20 - 13.40'],
    ['Kamis', 'DMI', '06.30 - 07.50'],
    ['Kamis', 'PBTGM', '07.50 - 09.10'],
    ['Kamis', 'BASDAT', '09.10 - 10.30'],
    ['Kamis', 'PKN', '11.00 - 12.20'],
    ['Kamis', 'BD', '12.20 - 13.40'],
    ['Jumat', 'PPB', '06.30 - 07.50'],
    ['Jumat', 'PBTGM', '07.50 - 09.10'],
    ['Jumat', 'B. ING', '09.10 - 10.30'],
  ];

  static Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'jadwal.db'),
        version: 1,
        onCreate: (d, v) async {
          await d.execute(
              'CREATE TABLE jadwal(id INTEGER PRIMARY KEY AUTOINCREMENT, hari TEXT, mapel TEXT, jam TEXT, guru TEXT, ruang TEXT)');
          for (final r in _awal) {
            await d.insert('jadwal', {
              'hari': r[0],
              'mapel': r[1],
              'jam': r[2],
              'guru': _guru[r[1]] ?? '-',
              'ruang': '-',
            });
          }
        },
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
