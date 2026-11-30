import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/data/basis_data.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  late Database db;

  setUp(() async {
    db = await bukaBasisData(
      pabrik: databaseFactoryFfi,
      lokasi: inMemoryDatabasePath,
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('tiga tabel terbentuk', () async {
    final rows = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type = 'table'",
    );
    final nama = rows.map((r) => r['name']).toList();
    expect(
      nama,
      containsAll(['perhitungan_overlay', 'titik_benkelman', 'kendaraan_lhr']),
    );
  });

  test('foreign_keys aktif', () async {
    final rows = await db.rawQuery('PRAGMA foreign_keys');
    expect(rows.first.values.first, 1);
  });

  test(
    'hapus perhitungan ikut menghapus titik dan kendaraan (CASCADE)',
    () async {
      await db.insert('perhitungan_overlay', {
        'id': 'p1',
        'created_at': '2026-11-25T08:00:00',
        'updated_at': '2026-11-25T08:00:00',
        'status_tahap': 'data_ruas',
        'nama_jalan': 'Jalan Uji',
        'kelas_jalan': 'lokal',
        'beban_acuan_ton': 8.16,
        'versi_aturan': 'panduan-v1.2',
      });
      await db.insert('titik_benkelman', {
        'id': 't1',
        'perhitungan_id': 'p1',
        'urut': 1,
        'sta': '0+100',
        'd1_mm': 0.00,
        'd3_mm': 0.34,
        'tu_c': 28.5,
        'tp_c': 44.0,
        'beban_ton': 8.16,
        'musim': 'kemarau',
        'status_titik': 'valid',
      });
      await db.insert('kendaraan_lhr', {
        'perhitungan_id': 'p1',
        'kode': '1',
        'lhr_awal': 100,
      });

      await db.delete(
        'perhitungan_overlay',
        where: 'id = ?',
        whereArgs: ['p1'],
      );

      final titik = await db.query('titik_benkelman');
      final kendaraan = await db.query('kendaraan_lhr');
      expect(titik, isEmpty);
      expect(kendaraan, isEmpty);
    },
  );

  test('k default 2 jika tidak diisi', () async {
    await db.insert('perhitungan_overlay', {
      'id': 'p2',
      'created_at': '2026-11-25T08:00:00',
      'updated_at': '2026-11-25T08:00:00',
      'status_tahap': 'data_ruas',
      'nama_jalan': 'Jalan Uji',
      'kelas_jalan': 'arteri',
      'beban_acuan_ton': 8.16,
      'versi_aturan': 'panduan-v1.2',
    });
    final rows = await db.query(
      'perhitungan_overlay',
      where: 'id = ?',
      whereArgs: ['p2'],
    );
    expect(rows.first['k'], 2);
  });
}
