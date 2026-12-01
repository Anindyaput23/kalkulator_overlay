import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

// Akses database lokal (SQLite lewat sqflite)
const String namaFileDatabase = 'kalkulator_overlay.db';
const int versiSkema = 3;

/// Daftar kolom induk (perhitungan_overlay)
const String _kolomInduk =
    'id, created_at, updated_at, status_tahap, nama_jalan, kelas_jalan, '
    'hl_cm, tanggal_hl, beban_acuan_ton, dr_mm, s_mm, fk_percent, status_fk, '
    'k, dwakil_mm, tahun_survei, jenis_pekerjaan, umur_rencana, '
    'kategori_pertumbuhan, i, jumlah_lajur_per_arah, dd, dl, sumber_parameter, '
    'r1, r2, cesa, drencana_mm, metode_cesa, versi_vdf, perbandingan, '
    'keputusan, ho_cm, versi_aturan';

const String _kolomTitik =
    'id, perhitungan_id, urut, sta, d1_mm, d3_mm, tu_c, tp_c, beban_ton, musim, '
    'ca, tt_c, tb_c, tl_c, ft, fkb_bb, db_mm, status_titik';

const String _kolomKendaraan =
    'perhitungan_id, kode, jenis, kategori, lhr_awal, vdf_faktual, vdf_normal, '
    'lhr_akhir, esa1, esa2';

String _sqlPerhitungan(String nama) =>
    '''
  CREATE TABLE $nama (
    id TEXT PRIMARY KEY,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    status_tahap TEXT NOT NULL,
    nama_jalan TEXT NOT NULL,
    kelas_jalan TEXT NOT NULL,
    hl_cm REAL,
    tanggal_hl TEXT,
    beban_acuan_ton REAL NOT NULL,
    dr_mm REAL,
    s_mm REAL,
    fk_percent REAL,
    status_fk TEXT,
    k REAL NOT NULL DEFAULT 2,
    dwakil_mm REAL,
    tahun_survei INTEGER,
    jenis_pekerjaan TEXT,
    umur_rencana INTEGER,
    kategori_pertumbuhan TEXT,
    i REAL,
    jumlah_lajur_per_arah INTEGER,
    dd REAL,
    dl REAL,
    sumber_parameter TEXT,
    r1 REAL,
    r2 REAL,
    cesa REAL,
    drencana_mm REAL,
    metode_cesa TEXT,
    versi_vdf TEXT,
    perbandingan TEXT,
    keputusan TEXT,
    ho_cm REAL,
    versi_aturan TEXT NOT NULL
  )
  ''';

String _sqlTitik(String nama, String induk) =>
    '''
  CREATE TABLE $nama (
    id TEXT PRIMARY KEY,
    perhitungan_id TEXT NOT NULL REFERENCES $induk(id) ON DELETE CASCADE,
    urut INTEGER NOT NULL,
    sta TEXT NOT NULL,
    d1_mm REAL NOT NULL,
    d3_mm REAL NOT NULL,
    tu_c REAL NOT NULL,
    tp_c REAL NOT NULL,
    beban_ton REAL NOT NULL,
    musim TEXT NOT NULL,
    ca REAL,
    tt_c REAL,
    tb_c REAL,
    tl_c REAL,
    ft REAL,
    fkb_bb REAL,
    db_mm REAL,
    status_titik TEXT NOT NULL
  )
  ''';

String _sqlKendaraan(String nama, String induk) =>
    '''
  CREATE TABLE $nama (
    perhitungan_id TEXT NOT NULL REFERENCES $induk(id) ON DELETE CASCADE,
    kode TEXT NOT NULL,
    jenis TEXT,
    kategori TEXT,
    lhr_awal REAL NOT NULL,
    vdf_faktual REAL,
    vdf_normal REAL,
    lhr_akhir REAL,
    esa1 REAL,
    esa2 REAL,
    PRIMARY KEY (perhitungan_id, kode)
  )
  ''';

const String _sqlPengaturan = '''
  CREATE TABLE pengaturan (
    kunci TEXT PRIMARY KEY,
    nilai TEXT NOT NULL
  )
  ''';

final List<String> skemaSql = [
  _sqlPerhitungan('perhitungan_overlay'),
  _sqlTitik('titik_benkelman', 'perhitungan_overlay'),
  _sqlKendaraan('kendaraan_lhr', 'perhitungan_overlay'),
  _sqlPengaturan,
];

Future<void> _migrasiKeV2(Database db) async {
  await db.execute(_sqlPerhitungan('perhitungan_overlay_baru'));
  await db.execute(
    'INSERT INTO perhitungan_overlay_baru ($_kolomInduk) '
    'SELECT $_kolomInduk FROM perhitungan_overlay',
  );

  await db.execute(
    _sqlTitik('titik_benkelman_baru', 'perhitungan_overlay_baru'),
  );
  await db.execute(
    'INSERT INTO titik_benkelman_baru ($_kolomTitik) '
    'SELECT $_kolomTitik FROM titik_benkelman',
  );

  await db.execute(
    _sqlKendaraan('kendaraan_lhr_baru', 'perhitungan_overlay_baru'),
  );
  await db.execute(
    'INSERT INTO kendaraan_lhr_baru ($_kolomKendaraan) '
    'SELECT $_kolomKendaraan FROM kendaraan_lhr',
  );

  await db.execute('DROP TABLE titik_benkelman');
  await db.execute('DROP TABLE kendaraan_lhr');
  await db.execute('DROP TABLE perhitungan_overlay');

  await db.execute(
    'ALTER TABLE perhitungan_overlay_baru RENAME TO perhitungan_overlay',
  );
  await db.execute(
    'ALTER TABLE titik_benkelman_baru RENAME TO titik_benkelman',
  );
  await db.execute('ALTER TABLE kendaraan_lhr_baru RENAME TO kendaraan_lhr');
}

Future<Database> bukaBasisData({
  DatabaseFactory? pabrik,
  String? lokasi,
}) async {
  final factory = pabrik ?? databaseFactory;
  final path = lokasi ?? p.join(await getDatabasesPath(), namaFileDatabase);

  return factory.openDatabase(
    path,
    options: OpenDatabaseOptions(
      version: versiSkema,
      // Wajib agar ON DELETE CASCADE bekerja (architecture bagian 4).
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, versi) async {
        for (final perintah in skemaSql) {
          await db.execute(perintah);
        }
      },
      onUpgrade: (db, versiLama, versiBaru) async {
        if (versiLama < 2) {
          await _migrasiKeV2(db);
        }
        if (versiLama < 3) {
          await db.execute(_sqlPengaturan);
        }
      },
    ),
  );
}
