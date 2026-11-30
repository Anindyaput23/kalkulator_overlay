import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/data/basis_data.dart';
import 'package:kalkulator_overlay/data/perhitungan_dao.dart';
import 'package:kalkulator_overlay/model/kendaraan_lhr.dart';
import 'package:kalkulator_overlay/model/perhitungan.dart';
import 'package:kalkulator_overlay/model/titik_bb.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Perhitungan buatInduk({
  required String id,
  String createdAt = '2026-11-25T08:00:00',
  String nama = 'Jalan Uji',
}) => Perhitungan(
  id: id,
  createdAt: createdAt,
  updatedAt: createdAt,
  statusTahap: 'data_ruas',
  namaJalan: nama,
  kelasJalan: 'lokal',
  bebanAcuanTon: 8.16,
  versiAturan: 'panduan-v1.2',
  hlCm: 10,
);

TitikBenkelman buatTitik(String perhitunganId, int urut, {double? ttC}) =>
    TitikBenkelman(
      id: '$perhitunganId-t$urut',
      perhitunganId: perhitunganId,
      urut: urut,
      sta: '0+${urut * 100}',
      d1Mm: 0.00,
      d3Mm: 0.34,
      tuC: 28.5,
      tpC: 44.0,
      bebanTon: 8.16,
      musim: 'kemarau',
      statusTitik: 'valid',
      ttC: ttC,
    );

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  late Database db;
  late PerhitunganDao dao;

  setUp(() async {
    db = await bukaBasisData(
      pabrik: databaseFactoryFfi,
      lokasi: inMemoryDatabasePath,
    );
    dao = PerhitunganDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('simpan lalu ambilDetail mengembalikan data yang sama', () async {
    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: buatInduk(id: 'p1'),
        titik: [buatTitik('p1', 1, ttC: 36.05), buatTitik('p1', 2)],
        kendaraan: [
          KendaraanLhr(
            perhitunganId: 'p1',
            kode: '5B',
            lhrAwal: 100,
            vdfFaktual: 1.3,
          ),
        ],
      ),
    );

    final hasil = await dao.ambilDetail('p1');
    expect(hasil, isNotNull);
    expect(hasil!.perhitungan.namaJalan, 'Jalan Uji');
    expect(hasil.perhitungan.hlCm, 10);
    expect(hasil.titik.length, 2);
    expect(hasil.titik.first.ttC, 36.05); // presisi penuh, tidak dibulatkan
    expect(hasil.kendaraan.single.kode, '5B');
    expect(hasil.kendaraan.single.vdfFaktual, 1.3);
  });

  test(
    'edit menulis ulang: titik lama yang tidak ada lagi ikut terhapus',
    () async {
      await dao.simpan(
        PerhitunganLengkap(
          perhitungan: buatInduk(id: 'p1'),
          titik: [buatTitik('p1', 1), buatTitik('p1', 2), buatTitik('p1', 3)],
        ),
      );
      await dao.simpan(
        PerhitunganLengkap(
          perhitungan: buatInduk(id: 'p1', nama: 'Jalan Revisi'),
          titik: [buatTitik('p1', 1)],
        ),
      );

      final hasil = await dao.ambilDetail('p1');
      expect(hasil!.perhitungan.namaJalan, 'Jalan Revisi');
      expect(hasil.titik.length, 1);
    },
  );

  test('edit mempertahankan created_at dari data awal', () async {
    await dao.simpan(PerhitunganLengkap(perhitungan: buatInduk(id: 'p1')));
    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: buatInduk(id: 'p1', nama: 'Jalan Revisi'),
      ),
    );
    final hasil = await dao.ambilDetail('p1');
    expect(hasil!.perhitungan.createdAt, '2026-11-25T08:00:00');
  });

  test('ambilSemua mengurutkan dari yang terbaru', () async {
    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: buatInduk(id: 'lama', createdAt: '2026-11-20T08:00:00'),
      ),
    );
    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: buatInduk(id: 'baru', createdAt: '2026-11-25T08:00:00'),
      ),
    );

    final daftar = await dao.ambilSemua();
    expect(daftar.map((p) => p.id).toList(), ['baru', 'lama']);
  });

  test('hapus menghapus titik dan kendaraan (CASCADE)', () async {
    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: buatInduk(id: 'p1'),
        titik: [buatTitik('p1', 1)],
        kendaraan: [KendaraanLhr(perhitunganId: 'p1', kode: '1', lhrAwal: 50)],
      ),
    );

    await dao.hapus('p1');

    expect(await dao.ambilDetail('p1'), isNull);
    expect(await db.query('titik_benkelman'), isEmpty);
    expect(await db.query('kendaraan_lhr'), isEmpty);
  });

  test('simpan yang gagal membatalkan seluruh transaksi', () async {
    // Dua titik dengan id sama melanggar primary key di titik ke-2.
    final titikRusak = [buatTitik('p1', 1), buatTitik('p1', 1)];

    await expectLater(
      dao.simpan(
        PerhitunganLengkap(
          perhitungan: buatInduk(id: 'p1'),
          titik: titikRusak,
        ),
      ),
      throwsA(anything),
    );

    // Induk tidak boleh tertulis sama sekali.
    expect(await dao.ambilDetail('p1'), isNull);
    expect(await db.query('perhitungan_overlay'), isEmpty);
  });

  test('ambilDetail untuk id yang tidak ada mengembalikan null', () async {
    expect(await dao.ambilDetail('tidak_ada'), isNull);
  });
}
