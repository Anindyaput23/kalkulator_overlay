import 'package:sqflite/sqflite.dart';

class PengaturanDao {
  PengaturanDao(this.db);

  final Database db;

  Future<String?> ambil(String kunci) async {
    final rows = await db.query(
      'pengaturan',
      where: 'kunci = ?',
      whereArgs: [kunci],
    );
    if (rows.isEmpty) return null;
    return rows.first['nilai'] as String?;
  }

  Future<void> simpan(String kunci, String nilai) async {
    await db.insert('pengaturan', {
      'kunci': kunci,
      'nilai': nilai,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
