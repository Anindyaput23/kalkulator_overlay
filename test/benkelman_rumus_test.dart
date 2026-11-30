import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/rumus/benkelman.dart';

/// Membaca tabel acuan Tt dan Tb dari asset. Tes dijalankan dari folder proyek.
List<List<double>> muatTabel6() {
  final file = File('assets/acuan/tabel6_tt_tb_v1.json');
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  final data = json['data'] as List<dynamic>;
  return data
      .map(
        (baris) => (baris as List<dynamic>)
            .map((nilai) => (nilai as num).toDouble())
            .toList(),
      )
      .toList();
}

void main() {
  final tabel6 = muatTabel6();

  test('titik contoh Tu 28,5 Tp 44,0 HL 10 cm sesuai harapan', () {
    final hasil = hitungTitik(
      tu: 28.5,
      tp: 44.0,
      hlCm: 10,
      d1Mm: 0.00,
      d3Mm: 0.34,
      bebanTon: 8.16,
      musim: 'kemarau',
      tabel6: tabel6,
      caKemarau: 1.20,
      caHujan: 0.90,
    );

    expect(hasil.tuTp, closeTo(72.5, 1e-4));
    expect(hasil.tt, closeTo(40.9, 1e-4));
    expect(
      hasil.tb,
      closeTo(36.05, 1e-4),
    ); // tidak dibulatkan ke 36,0 atau 36,1
    expect(hasil.tl, closeTo(40.3167, 1e-4));
    expect(hasil.ft, isNotNull);
    expect(hasil.ft!, closeTo(0.89947, 1e-4));
    expect(hasil.fkbBb, closeTo(0.99967, 1e-4));
    expect(hasil.db, isNotNull);
    expect(hasil.db!, closeTo(0.73372, 1e-4));
    expect(hasil.diteruskan, isTrue);
  });

  test('TL di luar 20–70 °C: Ft null, titik tidak diteruskan', () {
    expect(hitungFt(75, 10), isNull);
    expect(hitungFt(15, 10), isNull);
  });

  test('HL di bawah 10 cm memakai Rumus 8, bukan Rumus 9', () {
    final rumus8 = hitungFt(40, 5);
    final rumus9 = hitungFt(40, 10);
    expect(rumus8, isNotNull);
    expect(rumus9, isNotNull);
    expect(rumus8, isNot(closeTo(rumus9!, 1e-6)));
  });

  test('statistik segmen dR, S, dan FK untuk data sederhana', () {
    // dR = 2, S = akar((1 + 0 + 1) / 2) = 1, FK = 50%
    final segmen = hitungSegmen([1.0, 2.0, 3.0]);
    expect(segmen.n, 3);
    expect(segmen.dR, closeTo(2.0, 1e-9));
    expect(segmen.s, closeTo(1.0, 1e-9));
    expect(segmen.fk, closeTo(50.0, 1e-9));
    expect(benkelmanLolos(segmen.fk), isFalse);
  });

  test('status FK dengan batas atas inklusif', () {
    expect(statusFk(10), 'sangat_baik');
    expect(statusFk(10.5), 'baik');
    expect(statusFk(30), 'cukup_baik');
    expect(statusFk(30.1), 'tidak_diizinkan');
  });
}
