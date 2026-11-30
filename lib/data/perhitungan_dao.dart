import 'package:sqflite/sqflite.dart';

import '../model/kendaraan_lhr.dart';
import '../model/perhitungan.dart';
import '../model/titik_bb.dart';

class PerhitunganLengkap {
  PerhitunganLengkap({
    required this.perhitungan,
    this.titik = const [],
    this.kendaraan = const [],
  });

  final Perhitungan perhitungan;
  final List<TitikBenkelman> titik;
  final List<KendaraanLhr> kendaraan;
}

class PerhitunganDao {
  PerhitunganDao(this.db);

  final Database db;

  Future<void> simpan(PerhitunganLengkap data) async {
    final id = data.perhitungan.id;

    await db.transaction((txn) async {
      await txn.delete(
        'titik_benkelman',
        where: 'perhitungan_id = ?',
        whereArgs: [id],
      );
      await txn.delete(
        'kendaraan_lhr',
        where: 'perhitungan_id = ?',
        whereArgs: [id],
      );

      await txn.insert(
        'perhitungan_overlay',
        data.perhitungan.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      for (final t in data.titik) {
        await txn.insert('titik_benkelman', t.toMap());
      }
      for (final k in data.kendaraan) {
        await txn.insert('kendaraan_lhr', k.toMap());
      }
    });
  }

  /// Daftar perhitungan, dari yang terbaru.
  Future<List<Perhitungan>> ambilSemua() async {
    final rows = await db.query(
      'perhitungan_overlay',
      orderBy: 'created_at DESC',
    );
    return rows.map(Perhitungan.fromMap).toList();
  }

  /// Satu dokumen lengkap, atau null jika id tidak ditemukan.
  Future<PerhitunganLengkap?> ambilDetail(String id) async {
    final induk = await db.query(
      'perhitungan_overlay',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (induk.isEmpty) return null;

    final titik = await db.query(
      'titik_benkelman',
      where: 'perhitungan_id = ?',
      whereArgs: [id],
      orderBy: 'urut ASC',
    );
    final kendaraan = await db.query(
      'kendaraan_lhr',
      where: 'perhitungan_id = ?',
      whereArgs: [id],
    );

    return PerhitunganLengkap(
      perhitungan: Perhitungan.fromMap(induk.first),
      titik: titik.map(TitikBenkelman.fromMap).toList(),
      kendaraan: kendaraan.map(KendaraanLhr.fromMap).toList(),
    );
  }

  /// Menghapus dokumen. Titik dan kendaraan ikut terhapus lewat ON DELETE CASCADE.
  Future<void> hapus(String id) async {
    await db.delete('perhitungan_overlay', where: 'id = ?', whereArgs: [id]);
  }
}
