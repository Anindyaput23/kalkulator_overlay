import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/data/tabel_acuan.dart';

/// Pemuat untuk tes: membaca file dari folder proyek.
Future<String> bacaFile(String path) => File(path).readAsString();

void main() {
  test('semua tabel acuan termuat dan lolos pemeriksaan', () async {
    final tabel = await TabelAcuan.muat(bacaFile);

    expect(tabel.versiVdf, 'vdf_tabel_3_4_v1');
    expect(tabel.vdf.length, 20);
    expect(tabel.dlPerLajur.length, 4);
    expect(tabel.pertumbuhan.length, 3);
    expect(tabel.umurRencana.length, 3);
    expect(tabel.tabel6.length, 41);
  });

  test('nilai DL, pertumbuhan, dan umur rencana sesuai PRD', () async {
    final tabel = await TabelAcuan.muat(bacaFile);

    expect(tabel.dlPerLajur[1], 1.00);
    expect(tabel.dlPerLajur[4], 0.50);
    expect(tabel.pertumbuhan['Arteri dan perkotaan'], 0.048);
    expect(tabel.pertumbuhan['Jalan desa'], 0.010);
    expect(tabel.umurRencana['pm'], 5);
  });

  test('cari kode VDF mengembalikan nilai yang benar', () async {
    final tabel = await TabelAcuan.muat(bacaFile);

    expect(tabel.cariVdf('7C1').vdfFaktual, 15.3);
    expect(tabel.cariVdf('7C1').vdfNormal, 9.5);
    expect(tabel.cariVdf('5B').vdfFaktual, 1.3);
  });

  test('kode VDF yang tidak ada melempar ArgumentError', () async {
    final tabel = await TabelAcuan.muat(bacaFile);
    expect(() => tabel.cariVdf('99'), throwsArgumentError);
  });

  test('file kosong atau akarnya bukan objek ditolak', () async {
    await expectLater(
      TabelAcuan.muat((path) async => '[]'),
      throwsA(isA<FormatException>()),
    );
  });

  test('VDF dengan kode ganda ditolak', () async {
    final rusak = await bacaFile('assets/acuan/vdf_tabel_3_4_v1.json');
    final ganda = rusak.replaceFirst('"kode": "2"', '"kode": "1"');
    await expectLater(
      TabelAcuan.muat((path) async {
        return path == 'assets/acuan/vdf_tabel_3_4_v1.json'
            ? ganda
            : bacaFile(path);
      }),
      throwsA(isA<FormatException>()),
    );
  });

  test('tabel 6 dengan X tidak naik urut ditolak', () async {
    await expectLater(
      TabelAcuan.muat((path) async {
        if (path == 'assets/acuan/tabel6_tt_tb_v1.json') {
          return '{"versi":"x","data":[[46,1,1],[45,1,1]]}';
        }
        return bacaFile(path);
      }),
      throwsA(isA<FormatException>()),
    );
  });
}
