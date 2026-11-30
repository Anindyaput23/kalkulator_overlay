import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/data/basis_data.dart';
import 'package:kalkulator_overlay/data/perhitungan_dao.dart';
import 'package:kalkulator_overlay/data/tabel_acuan.dart';
import 'package:kalkulator_overlay/layanan/perhitungan.dart';
import 'package:kalkulator_overlay/validasi/validasi_input.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<String> bacaFile(String path) => File(path).readAsString();

DataRuas ruasValid({String? id, String nama = 'Jalan Uji'}) => DataRuas(
  id: id,
  namaJalan: nama,
  kelasJalan: 'lokal',
  hlCm: 10,
  tanggalHl: '2026-11-20',
);

final waktuUji = DateTime(2026, 11, 25, 8);

const titikContoh = InputTitik(
  sta: '0+000',
  d1Mm: 0.00,
  d3Mm: 0.34,
  tu: 28.5,
  tp: 44.0,
  bebanTon: 8.16,
  musim: 'kemarau',
);

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  late Database db;
  late PerhitunganLayanan layanan;

  setUp(() async {
    db = await bukaBasisData(
      pabrik: databaseFactoryFfi,
      lokasi: inMemoryDatabasePath,
    );
    final acuan = await TabelAcuan.muat(bacaFile);
    layanan = PerhitunganLayanan(dao: PerhitunganDao(db), acuan: acuan);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'Data Ruas valid disimpan sebagai dokumen baru dengan id unik',
    () async {
      final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
      final detail = await PerhitunganDao(db).ambilDetail(id);

      expect(id.length, 36); // format UUID
      expect(detail, isNotNull);
      expect(detail!.perhitungan.statusTahap, 'data_ruas');
      expect(detail.perhitungan.hlCm, 10);
      expect(detail.perhitungan.bebanAcuanTon, 8.16);
    },
  );

  test('HL nol ditolak dan tidak ada yang tersimpan', () async {
    const ruasRusak = DataRuas(
      namaJalan: 'Jalan Uji',
      kelasJalan: 'lokal',
      hlCm: 0,
      tanggalHl: '2026-11-20',
    );
    await expectLater(
      layanan.simpanDataRuas(ruasRusak, waktu: waktuUji),
      throwsA(isA<ValidasiGagalException>()),
    );
    expect(await db.query('perhitungan_overlay'), isEmpty);
  });

  test('tanggal HL tidak valid ditolak', () async {
    const ruasRusak = DataRuas(
      namaJalan: 'Jalan Uji',
      kelasJalan: 'lokal',
      hlCm: 10,
      tanggalHl: 'bukan-tanggal',
    );
    await expectLater(
      layanan.simpanDataRuas(ruasRusak, waktu: waktuUji),
      throwsA(isA<ValidasiGagalException>()),
    );
  });

  test('tiga titik identik lolos gerbang dan menyimpan Dwakil', () async {
    final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
    final hasil = await layanan.hitungDanSimpanBenkelman(id, [
      titikContoh,
      titikContoh,
      titikContoh,
    ], waktu: waktuUji);

    expect(hasil.lolos, isTrue);
    expect(hasil.alasanGagal, isEmpty);
    expect(hasil.dR!, closeTo(0.73372, 1e-4));
    expect(hasil.s!, closeTo(0, 1e-9)); // semua titik sama, S = 0
    expect(hasil.statusFk, 'sangat_baik');
    expect(hasil.dwakil!, closeTo(0.73372, 1e-4)); // dR + 2 x 0

    final detail = await PerhitunganDao(db).ambilDetail(id);
    expect(detail!.perhitungan.statusTahap, 'benkelman');
    expect(detail.titik.length, 3);
    expect(detail.titik.first.statusTitik, 'valid');
    expect(detail.titik.first.tbC, closeTo(36.05, 1e-4)); // tanpa pembulatan
  });

  test(
    'kurang dari 2 titik valid: tidak lolos, Dwakil tidak disimpan',
    () async {
      final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
      final hasil = await layanan.hitungDanSimpanBenkelman(id, [
        titikContoh,
      ], waktu: waktuUji);

      expect(hasil.lolos, isFalse);
      expect(hasil.alasanGagal.single, contains('minimal 2'));
      expect(hasil.dwakil, isNull);

      final detail = await PerhitunganDao(db).ambilDetail(id);
      expect(detail!.perhitungan.dwakilMm, isNull);
    },
  );

  test('titik dengan d3 lebih kecil dari d1 menolak seluruh Hitung', () async {
    final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
    const titikRusak = InputTitik(
      sta: '0+100',
      d1Mm: 0.50,
      d3Mm: 0.34,
      tu: 28.5,
      tp: 44.0,
      bebanTon: 8.16,
      musim: 'kemarau',
    );

    await expectLater(
      layanan.hitungDanSimpanBenkelman(id, [
        titikContoh,
        titikRusak,
      ], waktu: waktuUji),
      throwsA(
        isA<ValidasiGagalException>().having(
          (e) => e.toString(),
          'pesan',
          contains('STA 0+100'),
        ),
      ),
    );

    // Tidak ada titik yang tertulis, dan tahap tetap data_ruas.
    final detail = await PerhitunganDao(db).ambilDetail(id);
    expect(detail!.titik, isEmpty);
    expect(detail.perhitungan.statusTahap, 'data_ruas');
  });

  test(
    'edit Data Ruas membersihkan hasil lama, input titik tetap ada',
    () async {
      final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
      await layanan.hitungDanSimpanBenkelman(id, [
        titikContoh,
        titikContoh,
        titikContoh,
      ], waktu: waktuUji);

      await layanan.simpanDataRuas(
        ruasValid(id: id, nama: 'Jalan Revisi'),
        waktu: waktuUji,
      );

      final detail = await PerhitunganDao(db).ambilDetail(id);
      expect(detail!.perhitungan.namaJalan, 'Jalan Revisi');
      expect(detail.perhitungan.statusTahap, 'data_ruas');
      expect(detail.perhitungan.dwakilMm, isNull); // hasil lama hilang
      expect(detail.titik.length, 3); // input tetap ada
      expect(detail.titik.first.ttC, isNull); // hasil titik hilang
      expect(detail.titik.first.dbMm, isNull);
      expect(detail.titik.first.statusTitik, statusTitikBelumDihitung);
      expect(detail.perhitungan.createdAt, waktuUji.toIso8601String());
    },
  );

  test('edit dengan id yang tidak ada melempar error', () async {
    await expectLater(
      layanan.simpanDataRuas(ruasValid(id: 'tidak_ada'), waktu: waktuUji),
      throwsStateError,
    );
  });
}
