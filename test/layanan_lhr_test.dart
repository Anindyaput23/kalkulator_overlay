import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/data/basis_data.dart';
import 'package:kalkulator_overlay/data/perhitungan_dao.dart';
import 'package:kalkulator_overlay/data/tabel_acuan.dart';
import 'package:kalkulator_overlay/layanan/perhitungan.dart';
import 'package:kalkulator_overlay/validasi/validasi_input.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<String> bacaFile(String path) => File(path).readAsString();

/// Fixture dari data survei nyata. Dibuat oleh tools/buat_fixture_lhr.ps1.
const String fixturePath = 'test/fixtures/lhr_survei.json';

final waktuUji = DateTime(2026, 11, 25, 8);

DataRuas ruasValid() => const DataRuas(
      namaJalan: 'Jalan Uji',
      kelasJalan: 'kolektor',
      hlCm: 10,
      tanggalHl: '2026-11-20',
    );

const titikContoh = InputTitik(
  sta: '0+000',
  d1Mm: 0.00,
  d3Mm: 0.34,
  tu: 28.5,
  tp: 44.0,
  bebanTon: 8.16,
  musim: 'kemarau',
);

InputLhr lhrUji({
  Map<String, int> lhr = const {'7C1': 1},
  String jenis = 'pn',
  String kategori = 'Kolektor rural',
  int lajur = 1,
}) =>
    InputLhr(
      tahunSurvei: 2025,
      lhrAwal: lhr,
      jenisPekerjaan: jenis,
      kategoriPertumbuhan: kategori,
      jumlahLajurPerArah: lajur,
    );

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  late Database db;
  late PerhitunganDao dao;
  late PerhitunganLayanan layanan;

  setUp(() async {
    db = await bukaBasisData(
      pabrik: databaseFactoryFfi,
      lokasi: inMemoryDatabasePath,
    );
    dao = PerhitunganDao(db);
    final acuan = await TabelAcuan.muat(bacaFile);
    layanan = PerhitunganLayanan(dao: dao, acuan: acuan);
  });

  tearDown(() async {
    await db.close();
  });

  /// Menyiapkan dokumen yang Benkelman-nya lolos (tiga titik identik, dR = 0,73372).
  Future<String> siapkanBenkelmanLolos() async {
    final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
    await layanan.hitungDanSimpanBenkelman(
      id,
      [titikContoh, titikContoh, titikContoh],
      waktu: waktuUji,
    );
    return id;
  }

  test('LHR ditolak jika Benkelman belum lolos', () async {
    final id = await layanan.simpanDataRuas(ruasValid(), waktu: waktuUji);
    await expectLater(
      layanan.simpanLhr(id, lhrUji(), waktu: waktuUji),
      throwsStateError,
    );
  });

  test('pratinjau overlay tidak mengubah status dan tidak menyimpan', () async {
    final id = await siapkanBenkelmanLolos();
    await layanan.simpanLhr(id, lhrUji(), waktu: waktuUji);

    await layanan.hitungOverlay(id);

    final detail = await dao.ambilDetail(id);
    expect(detail!.perhitungan.statusTahap, 'lhr');
    expect(detail.perhitungan.keputusan, isNull);
    expect(detail.perhitungan.hoCm, isNull);
  });

  test('1 truk: Drencana di atas Dwakil, keputusan O01, Ho kosong', () async {
    final id = await siapkanBenkelmanLolos();
    await layanan.simpanLhr(id, lhrUji(), waktu: waktuUji);

    final pratinjau = await layanan.hitungOverlay(id);

    // CESA sekitar 31.000 menghasilkan Drencana sekitar 2,04 mm > Dwakil 0,73372.
    expect(pratinjau.drencana, greaterThan(pratinjau.dwakil));
    expect(pratinjau.keputusan, 'O01');
    expect(pratinjau.ho, isNull);

    await layanan.simpanOverlay(id, waktu: waktuUji);

    final detail = await dao.ambilDetail(id);
    expect(detail!.perhitungan.statusTahap, 'selesai');
    expect(detail.perhitungan.hoCm, isNull);
    expect(detail.perhitungan.perbandingan, 'dwakil_le_drencana');
  });

  test('300 truk: Drencana di bawah Dwakil, keputusan O02, Ho dihitung', () async {
    final id = await siapkanBenkelmanLolos();
    await layanan.simpanLhr(
      id,
      lhrUji(lhr: const {'7C1': 300}),
      waktu: waktuUji,
    );

    final pratinjau = await layanan.hitungOverlay(id);

    // CESA sekitar 7,5 juta menghasilkan Drencana sekitar 0,58 mm < Dwakil 0,73372.
    expect(pratinjau.drencana, lessThan(pratinjau.dwakil));
    expect(pratinjau.keputusan, 'O02');
    expect(pratinjau.ho, isNotNull);
    expect(pratinjau.ho!, greaterThan(0));

    await layanan.simpanOverlay(id, waktu: waktuUji);

    final detail = await dao.ambilDetail(id);
    expect(detail!.perhitungan.perbandingan, 'dwakil_gt_drencana');
    expect(detail.perhitungan.hoCm, closeTo(pratinjau.ho!, 1e-9));
  });

  test('semua 20 kode tersimpan, termasuk yang LHR-nya nol (TC-08)', () async {
    final id = await siapkanBenkelmanLolos();
    await layanan.simpanLhr(id, lhrUji(), waktu: waktuUji);

    final detail = await dao.ambilDetail(id);
    expect(detail!.kendaraan.length, 20);

    final kodeSatu = detail.kendaraan.firstWhere((k) => k.kode == '1');
    expect(kodeSatu.lhrAwal, 0);
    expect(kodeSatu.esa1, 0);
    expect(kodeSatu.esa2, 0);
  });

  test('total LHR nol ditolak', () async {
    final id = await siapkanBenkelmanLolos();
    await expectLater(
      layanan.simpanLhr(id, lhrUji(lhr: const {'7C1': 0}), waktu: waktuUji),
      throwsA(isA<ValidasiGagalException>()),
    );
  });

  test('kode kendaraan yang tidak dikenal ditolak', () async {
    final id = await siapkanBenkelmanLolos();
    await expectLater(
      layanan.simpanLhr(id, lhrUji(lhr: const {'99': 5}), waktu: waktuUji),
      throwsA(isA<ValidasiGagalException>()),
    );
  });

  test('edit Benkelman membuang LHR dan overlay, input titik tetap ada', () async {
    final id = await siapkanBenkelmanLolos();
    await layanan.simpanLhr(id, lhrUji(), waktu: waktuUji);
    await layanan.simpanOverlay(id, waktu: waktuUji);

    await layanan.hitungDanSimpanBenkelman(
      id,
      [titikContoh, titikContoh, titikContoh],
      waktu: waktuUji,
    );

    final detail = await dao.ambilDetail(id);
    expect(detail!.perhitungan.statusTahap, 'benkelman');
    expect(detail.perhitungan.keputusan, isNull);
    expect(detail.perhitungan.tahunSurvei, isNull);
    expect(detail.perhitungan.cesa, isNull);
    expect(detail.titik.length, 3);
  });

  test(
    'data survei nyata dari fixture lolos alur lengkap',
    () async {
      final json = jsonDecode(File(fixturePath).readAsStringSync())
          as Map<String, dynamic>;
      final lhrMentah = json['lhr_awal'] as Map<String, dynamic>;
      final input = InputLhr(
        tahunSurvei: json['tahun_survei'] as int,
        lhrAwal: lhrMentah.map((k, v) => MapEntry(k, (v as num).toInt())),
        jenisPekerjaan: json['jenis_pekerjaan'] as String,
        kategoriPertumbuhan: json['kategori_pertumbuhan'] as String,
        jumlahLajurPerArah: json['jumlah_lajur_per_arah'] as int,
      );

      final id = await siapkanBenkelmanLolos();
      final lhr = await layanan.simpanLhr(id, input, waktu: waktuUji);
      final pratinjau = await layanan.hitungOverlay(id);
      await layanan.simpanOverlay(id, waktu: waktuUji);

      expect(lhr.cesa, greaterThan(0));
      expect(['O01', 'O02'], contains(pratinjau.keputusan));
    },
    skip: File(fixturePath).existsSync()
        ? false
        : 'Belum ada fixture. Jalankan tools/buat_fixture_lhr.ps1 dulu.',
  );
}